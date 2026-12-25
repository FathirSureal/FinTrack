package servlets;

import dao.ShopDAO;
import dao.WalletDAO;
import model.Product;
import model.ShopPayment;
import service.MidtransSandbox;
import service.PaymentService;
import model.User;
import service.ShoppingManager;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.UUID;
import model.Sale;
import java.util.List;

@WebServlet(urlPatterns = {"/shop", "/shop/detail"})
public class ShopServlet extends HttpServlet {
    private User requireUser(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        res.setHeader("Cache-Control", "no-store");
        HttpSession session = req.getSession(false);
        Object value = session == null ? null : session.getAttribute("user");
        if (!(value instanceof User)) {
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return null;
        }
        return (User) value;
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        User user = requireUser(req, res);
        if (user == null) return;
        HttpSession session = req.getSession(false);
        if (session.getAttribute("shopToken") == null) {
            session.setAttribute("shopToken", UUID.randomUUID().toString());
        }
        String panel = req.getParameter("panel");
        try {
            ShopDAO.transaction(user, false, dao -> {
                ShoppingManager shop = new ShoppingManager(dao, user);
                req.setAttribute("products", shop.getProducts());
                req.setAttribute("cart", shop.getCart(user));
                req.setAttribute("favoriteIds", shop.getFavoriteIds());
                if ("/shop/detail".equals(req.getServletPath())) {
                    req.setAttribute("selected", shop.getProduct(req.getParameter("id")));
                } else if ("history".equals(panel)) {
    req.setAttribute("shippingProfile", dao.loadShippingProfile(user));

    List<Sale> sales = shop.getPurchaseHistory(user);

    req.setAttribute("history", sales);
    req.setAttribute("orderHistory", dao.loadOrderHistory(user, sales));

    req.setAttribute("panel", "history");
} else if ("cart".equals(panel)) {
    req.setAttribute("shippingProfile", dao.loadShippingProfile(user));
    ShopPayment payment = dao.activePayment(user);
                    req.setAttribute("shopPayment", payment);
                    if (payment != null && "PENDING".equals(payment.getState())
                            && MidtransSandbox.validUrl(payment.getRedirectUrl())) {
                        req.setAttribute("paymentUrl", payment.getRedirectUrl());
                    }
                    req.setAttribute("review", shop.reviewKey(user));
                    req.setAttribute("panel", "cart");
                }
                return null;
            });
        } catch (IllegalArgumentException e) {
            res.sendError(404, "Produk tidak ditemukan.");
            return;
        } catch (SQLException e) {
            log("Shop gagal dibaca", e);
            res.sendError(503, "Shop belum tersedia. Periksa koneksi dan tabel Shop, termasuk shop_payments.");
            return;
        }
        if ("cart".equals(req.getAttribute("panel"))) {
            // Daftar ini hanya untuk tampilan. Saldo diperiksa ulang saat checkout.
            req.setAttribute("shopWallets", new WalletDAO().getWalletsByUserId(user.getUserID()));
        }
        req.setAttribute("shopMessage", session.getAttribute("shopMessage"));
        req.setAttribute("shopFailed", session.getAttribute("shopFailed"));
        session.removeAttribute("shopMessage");
        session.removeAttribute("shopFailed");
        req.getRequestDispatcher("/shop.jsp").forward(req, res);
    }

    private int quantity(HttpServletRequest req) {
        try {
            int qty = Integer.parseInt(req.getParameter("qty"));
            if (qty > 0) return qty;
        } catch (NumberFormatException e) {
            // Gunakan satu pesan untuk semua jumlah yang tidak valid.
        }
        throw new IllegalArgumentException("Jumlah harus berupa bilangan bulat positif.");
    }

    private int selectedWallet(HttpServletRequest req) {
        try {
            int accountId = Integer.parseInt(req.getParameter("accountId"));
            if (accountId > 0) return accountId;
        } catch (NumberFormatException e) {
            // Pilihan kosong atau bukan angka.
        }
        throw new IllegalArgumentException("Pilih dompet untuk checkout.");
    }
    private int selectedSale(HttpServletRequest req) {
    try {
        int saleId = Integer.parseInt(req.getParameter("saleId"));
        if (saleId > 0) return saleId;
    } catch (NumberFormatException e) {
        // Parameter kosong atau bukan angka.
    }

    throw new IllegalArgumentException("ID pesanan tidak valid.");
}
    private String process(ShoppingManager shop, User user, String action,
                           HttpServletRequest req) throws SQLException {
        Product p = shop.getProduct(req.getParameter("id"));
        switch (action) {
            case "add":
                shop.addToCart(user, p, quantity(req));
                return "Produk ditambahkan ke keranjang.";
            case "quantity":
                shop.changeQuantity(user, p, quantity(req));
                return "Jumlah diperbarui.";
            case "remove":
                shop.removeFromCart(user, p);
                return "Produk dihapus dari keranjang.";
            case "favorite":
                shop.addFavorite(user, p);
                return "Produk ditambahkan ke favorit.";
            case "unfavorite":
                shop.removeFavorite(user, p);
                return "Produk dihapus dari favorit.";
            default:
                throw new IllegalArgumentException("Aksi tidak dikenali.");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        req.setCharacterEncoding("UTF-8");
        User user = requireUser(req, res);
        if (user == null) return;
        HttpSession session = req.getSession(false);
        String token = (String) session.getAttribute("shopToken");
        if (token == null || !token.equals(req.getParameter("token"))) {
            res.sendError(403, "Muat ulang halaman Shop sebelum mencoba lagi.");
            return;
        }
        String action = req.getParameter("action");
        if (action == null) {
            res.sendError(400, "Aksi belum dipilih.");
            return;
        }
        boolean check = "checkPayment".equals(action);
        boolean cancel = "cancelPayment".equals(action);
        boolean auto = check && "1".equals(req.getParameter("auto"));
        boolean editCart = "add".equals(action) || "quantity".equals(action) || "remove".equals(action);
        String panel = (editCart || "checkout".equals(action) || check || cancel)
                ? "cart" : "";
        String message;
boolean failed = false;
try {
    if ("confirmReceipt".equals(action)) {
        panel = "history";

        int saleId = selectedSale(req);

        boolean confirmed = ShopDAO.transaction(user, true,
                dao -> dao.confirmReceipt(user, saleId));

        failed = !confirmed;

        message = confirmed
                ? "Pesanan #" + saleId + " sudah diterima dan selesai."
                : "Pesanan tidak ditemukan atau tidak dapat dikonfirmasi.";

    } else if ("checkout".equals(action)) {
                new PaymentService().begin(user, selectedWallet(req), req.getParameter("review"));
                message = "Pesanan siap. Buka Midtrans Sandbox untuk melakukan simulasi pembayaran.";
            } else if (check || cancel) {
                if (!auto && "history".equals(req.getParameter("panel"))) {
        panel = "history";
    }

    String state = new PaymentService().sync(
            user, req.getParameter("orderId"), cancel);
                if ("PAID".equals(state)) {
                    panel = "history";
                    message = "Pembayaran Sandbox terverifikasi. Pengeluaran Shopping sudah tercatat.";
                } else if ("CLOSED".equals(state)) {
                    message = "Pembayaran ditutup. Saldo dan stok tidak berubah.";
                } else {
                    if (auto) {
                        res.setStatus(204);
                        return;
                    }
                    message = "CREATING".equals(state) ? "Tunggu sebentar, lalu cek lagi."
                            : "Pembayaran belum selesai. Jika sudah membayar, cek lagi dan jangan bayar ulang.";
                }
            } else {
                message = ShopDAO.transaction(user, true, dao -> {
                    if (editCart && dao.activePayment(user) != null) {
                        throw new IllegalArgumentException("Selesaikan pembayaran yang aktif di Cart dahulu.");
                    }
                    return process(new ShoppingManager(dao, user), user, action, req);
                });
            }
        } catch (IllegalArgumentException e) {
            failed = true;
            message = e.getMessage();
        } catch (SQLException e) {
    log("Perubahan Shop gagal", e);
    failed = true;

    message = "confirmReceipt".equals(action)
            ? "Konfirmasi belum berhasil. Periksa riwayat pesanan lalu coba lagi."
            : "Pencatatan belum selesai. Periksa Cart dan gunakan Check payment jika sudah membayar.";
}
        session.setAttribute("shopMessage", message);
        session.setAttribute("shopFailed", failed);
        if (auto) {
            // Saat gagal, JSP mematikan pemeriksaan otomatis dan menampilkan pesan.
            res.setHeader("X-Shop-Result", panel);
            res.setStatus(204);
            return;
        }
        res.sendRedirect(req.getContextPath() + "/shop" + (panel.isEmpty() ? "" : "?panel=" + panel));
    }
}
