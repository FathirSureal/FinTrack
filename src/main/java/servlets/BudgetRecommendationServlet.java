package servlets;

import com.google.gson.Gson;
import dao.BudgetDAO;
import dao.CategoryDAO;
import java.time.YearMonth;
import java.util.UUID;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.Map;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import model.BudgetRecommendation;
import model.User;
import service.BudgetRecommendationManager;
import service.GeminiRecommender;

@WebServlet("/budget/recommendation")
public class BudgetRecommendationServlet extends HttpServlet {
    private static final Gson JSON = new Gson();
    private static final String DRAFT = "budgetAiDraft";
    private static final String BUSY = "budgetAiBusy";
    // Setiap sesi memegang drafnya sendiri. UUID membedakan usulan dari dua tab.
    private static class Draft {
        final String token = UUID.randomUUID().toString();
        final int owner;
        final BudgetRecommendationManager manager;
        final BudgetRecommendation item;
        final BudgetDAO.Summary data;

        Draft(int userId, int categoryId) {
            owner = userId;
            BudgetDAO dao = new BudgetDAO();
            YearMonth month = YearMonth.now();
            data = dao.getRecommendationContext(userId, categoryId, month);
            if (data.income.signum() <= 0) {
                throw new IllegalArgumentException("Catat pemasukan bulan ini di menu Transaction terlebih dahulu.");
            }
            if (data.income.compareTo(BigDecimal.valueOf(data.income.doubleValue())) != 0) {
                throw new IllegalArgumentException("Pemasukan di luar batas perhitungan.");
            }
            manager = new BudgetRecommendationManager(userId,
                    new GeminiRecommender(data.remaining(), data.currentExpense), new CategoryDAO(), dao);
            manager.requestRecommendation(userId, data.income.doubleValue(),
                    Map.of(data.category, data.previousExpense.doubleValue()), categoryId);
            if (!month.equals(YearMonth.now())) {
                throw new IllegalArgumentException("Bulan sudah berganti. Minta rekomendasi baru.");
            }
            item = manager.getListRecommendations().get(0);
        }

        void apply(int userId, double percentage, double threshold) {
            int id = item.getRecommendationID();
            BudgetRecommendation edited = new BudgetRecommendation(id, item.getCategoryId(),
                    item.getCategoryName(), percentage, threshold, item.getReason());
            manager.editRecommendation(id, edited);
            manager.applyRecommendation(id, userId);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        req.setCharacterEncoding("UTF-8");
        res.setContentType("application/json;charset=UTF-8");
        res.setHeader("Cache-Control", "no-store");
        HttpSession session = req.getSession(false);
        User user = session == null ? null : (User) session.getAttribute("user");
        if (user == null) {
            error(res, 401, "Sesi habis. Silakan login kembali.");
            return;
        }
        String csrf = req.getHeader("X-Budget-CSRF");
        if (csrf == null || !csrf.equals(session.getAttribute("budgetCsrf"))) {
            error(res, 403, "Muat ulang halaman Budget lalu coba lagi.");
            return;
        }
        int userId = user.getUserID();
        String action = req.getParameter("action");
        try {
            if ("generate".equals(action)) {
                int category = Integer.parseInt(req.getParameter("categoryId"));
                synchronized (session) {
                    if (session.getAttribute(BUSY) != null) {
                        error(res, 409, "Permintaan sebelumnya masih diproses.");
                        return;
                    }
                    session.setAttribute(BUSY, true);
                    session.removeAttribute(DRAFT);
                }
                Draft draft;
                try {
                    draft = new Draft(userId, category);
                    if (session.getAttribute("user") != user) {
                        error(res, 401, "Sesi berubah. Silakan login kembali.");
                        return;
                    }
                    session.setAttribute(DRAFT, draft);
                } finally {
                    session.removeAttribute(BUSY);
                }
                res.getWriter().write(JSON.toJson(Map.of(
                        "id", draft.token, "category", draft.item.getCategoryName(),
                        "income", draft.data.income.toPlainString(),
                        "remaining", draft.data.remaining().toPlainString(),
                        "spent", draft.data.currentExpense.toPlainString(),
                        "previous", draft.data.previousExpense.toPlainString(),
                        "amount", BigDecimal.valueOf(draft.item.getAmount()).toBigInteger().toString(), "percentage", draft.item.getPercentage(),
                        "threshold", draft.item.getThreshold(), "reason", draft.item.getReason())));
                return;
            }
            if (!"apply".equals(action) && !"discard".equals(action)) {
                error(res, 400, "Aksi tidak dikenal.");
                return;
            }
            synchronized (session) {
                Draft draft = (Draft) session.getAttribute(DRAFT);
                if (draft == null || !draft.token.equals(req.getParameter("id")) || draft.owner != userId) {
                    error(res, 409, "Usulan sudah berubah. Minta rekomendasi baru.");
                    return;
                }
                if ("apply".equals(action)) {
                    draft.apply(userId,
                            percent(req.getParameter("percentage")), percent(req.getParameter("threshold")));
                    session.setAttribute("successMessage", "Budget berhasil diterapkan.");
                } else {
                    draft.manager.discardRecommendation(draft.item.getRecommendationID());
                }
                session.removeAttribute(DRAFT);
            }
            res.getWriter().write("{\"ok\":true}");
        } catch (NumberFormatException e) {
            error(res, 400, "Kategori atau persentase tidak valid.");
        } catch (IllegalArgumentException e) {
            error(res, 422, e.getMessage());
        } catch (IllegalStateException e) {
            if (e.getCause() != null) log("Budget AI: " + e.getCause().getClass().getSimpleName());
            error(res, 503, e.getMessage());
        } catch (RuntimeException e) {
            log("Budget AI: " + e.getClass().getSimpleName());
            error(res, 500, "Permintaan belum berhasil. Muat ulang halaman dan coba lagi.");
        }
    }

    private double percent(String value) {
        if (value == null || !value.matches("[0-9]{1,3}([.][0-9]{1,2})?")) throw new NumberFormatException();
        return Double.parseDouble(value);
    }

    private void error(HttpServletResponse res, int status, String message) throws IOException {
        res.setStatus(status);
        res.getWriter().write(JSON.toJson(Map.of("error", message)));
    }
}