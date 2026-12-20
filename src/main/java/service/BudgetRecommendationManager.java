package service;

import dao.BudgetDAO;
import dao.CategoryDAO;
import model.Budget;
import model.BudgetRecommendation;
import model.Category;
import java.math.BigDecimal;
import java.sql.Date;
import java.time.YearMonth;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class BudgetRecommendationManager {
    private final AIRecommender recommender;
    private final CategoryDAO categories;
    private final BudgetDAO budgets;
    private final int owner;
    private final Map<Integer, BudgetRecommendation> drafts = new LinkedHashMap<>();
    private double income;
    private YearMonth month;
    private int nextId = 1;

    public BudgetRecommendationManager(int userId, AIRecommender recommender,
                                       CategoryDAO categories, BudgetDAO budgets) {
        if (userId <= 0) throw new IllegalArgumentException("User tidak valid.");
        this.owner = userId;
        this.recommender = recommender;
        this.categories = categories;
        this.budgets = budgets;
    }

    // Method asli tetap dapat dipanggil untuk semua kategori pengeluaran.
    public synchronized void requestRecommendation(int userId, double monthlyIncome,
                                                   Map<Category, Double> expenseHistory) {
        checkOwner(userId);
        generate(monthlyIncome, expenseHistory, categories.getAllCategories());
    }

    // Overload untuk tombol Rekomendasi AI pada satu kategori.
    public synchronized void requestRecommendation(int userId, double monthlyIncome,
                                                   Map<Category, Double> expenseHistory, int categoryId) {
        checkOwner(userId);
        Category selected = categories.getCategoryById(categoryId);
        if (selected == null || !"expense".equalsIgnoreCase(selected.getType())) {
            throw new IllegalArgumentException("Pilih kategori pengeluaran yang tersedia.");
        }
        generate(monthlyIncome, expenseHistory, List.of(selected));
    }

    private void generate(double monthlyIncome, Map<Category, Double> history, List<Category> selected) {
        YearMonth period = YearMonth.now();
        List<BudgetRecommendation> rows =
                recommender.generateRecommendation(monthlyIncome, history, selected);
        Map<Integer, BudgetRecommendation> fresh = new LinkedHashMap<>();
        for (BudgetRecommendation r : rows) {
            int id = nextId++;
            fresh.put(id, copy(id, r, r.getPercentage(), r.getThreshold(), monthlyIncome));
        }
        if (fresh.isEmpty()) throw new IllegalStateException("Rekomendasi kosong.");
        drafts.clear();
        drafts.putAll(fresh);
        income = monthlyIncome;
        month = period;
    }

    public synchronized List<BudgetRecommendation> getListRecommendations() {
        List<BudgetRecommendation> result = new ArrayList<>();
        for (BudgetRecommendation r : drafts.values()) {
            result.add(copy(r.getRecommendationID(), r, r.getPercentage(), r.getThreshold(), income));
        }
        return result;
    }

    public synchronized void editRecommendation(int id, BudgetRecommendation newData) {
        BudgetRecommendation old = find(id);
        BudgetRecommendation edited = copy(id, old, newData.getPercentage(), newData.getThreshold(), income);
        BigDecimal total = BigDecimal.ZERO;
        BigDecimal sum = BigDecimal.ZERO;
        for (BudgetRecommendation r : drafts.values()) {
            BudgetRecommendation item = r.getRecommendationID() == id ? edited : r;
            total = total.add(BigDecimal.valueOf(item.getPercentage()));
            sum = sum.add(BigDecimal.valueOf(item.getAmount()));
        }
        if (total.compareTo(BigDecimal.valueOf(100)) > 0 || sum.compareTo(BigDecimal.valueOf(income)) > 0) {
            throw new IllegalArgumentException("Total usulan melebihi pendapatan.");
        }
        drafts.put(id, edited);
    }

    public synchronized void applyRecommendation(int id, int userId) {
        checkOwner(userId);
        BudgetRecommendation r = find(id);
        if (!YearMonth.now().equals(month)) {
            throw new IllegalArgumentException("Bulan sudah berganti. Minta rekomendasi baru.");
        }
        Budget b = r.toBudget(owner, Date.valueOf(month.atDay(1)), Date.valueOf(month.atEndOfMonth()));
        if (!budgets.applyBudget(b, income)) {
            throw new IllegalArgumentException("Data berubah atau sisa alokasi tidak cukup. Minta usulan baru.");
        }
        drafts.remove(id);
    }

    public synchronized void discardRecommendation(int id) {
        find(id);
        drafts.remove(id);
    }

    private void checkOwner(int userId) {
        if (owner != userId) throw new SecurityException("User tidak sesuai.");
    }

    private BudgetRecommendation find(int id) {
        BudgetRecommendation r = drafts.get(id);
        if (r == null) throw new IllegalArgumentException("Rekomendasi tidak ditemukan.");
        return r;
    }

    private BudgetRecommendation copy(int id, BudgetRecommendation r, double percentage,
                                      double threshold, double monthlyIncome) {
        BudgetRecommendation item = new BudgetRecommendation(id, r.getCategoryId(),
                r.getCategoryName(), percentage, threshold, r.getReason());
        item.calculateAmount(monthlyIncome);
        return item;
    }
}