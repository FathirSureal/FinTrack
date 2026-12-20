package service;

import dao.ShopDAO;
import model.ShopPayment;
import model.User;
import java.sql.SQLException;

// Panggilan jaringan selalu di luar transaksi database agar koneksi dan kunci segera dilepas.
public final class PaymentService {
    private final MidtransSandbox gateway = new MidtransSandbox();

    public void begin(User user, int accountId, String review) throws SQLException {
        ShopPayment payment = ShopDAO.transaction(user, true, dao ->
                new ShoppingManager(dao, user).preparePayment(user, accountId, review));
        MidtransSandbox.Page page;
        try {
            page = gateway.create(payment);
        } catch (IllegalArgumentException error) {
            // Belum ada tautan yang diserahkan ke pengguna.
            ShopDAO.transaction(user, true, dao -> {
                dao.closePayment(payment);
                return null;
            });
            throw error;
        }
        ShopDAO.transaction(user, true, dao -> {
            dao.readyPayment(payment, page.token, page.url);
            return null;
        });
    }

    private ShopPayment load(ShopDAO dao, User user, String orderId) throws SQLException {
        if (orderId == null || !orderId.matches("FT-[a-f0-9]{32}")) {
            throw new IllegalArgumentException("Nomor pesanan tidak valid.");
        }
        ShopPayment payment = dao.findPayment(user, orderId);
        if (payment == null) throw new IllegalArgumentException("Pesanan tidak ditemukan.");
        return payment;
    }

    public String sync(User user, String orderId, boolean cancel) throws SQLException {
        ShopPayment before = ShopDAO.transaction(user, false, dao -> load(dao, user, orderId));
        if (!before.isActive()) return before.getState();
        if ("CREATING".equals(before.getState())) {
            // Pulihkan jika server mati sebelum tautan tersimpan. URL belum pernah ditampilkan.
            if (System.currentTimeMillis() - before.getStartedMs() < 90000L) return "CREATING";
            return ShopDAO.transaction(user, true, dao -> {
                dao.closePayment(before);
                return load(dao, user, orderId).getState();
            });
        }

        if ("PENDING".equals(before.getState())) {
            MidtransSandbox.Result result = cancel ? gateway.cancel(before) : gateway.status(before);
            if (result == MidtransSandbox.Result.WAITING || result == MidtransSandbox.Result.NOT_STARTED) {
                return "PENDING";
            }
            // Simpan bukti status lebih dahulu. Bila saldo atau stok berubah, tidak perlu bayar ulang.
            String persisted = ShopDAO.transaction(user, true, dao -> {
                ShopPayment latest = load(dao, user, orderId);
                if (!"PENDING".equals(latest.getState())) return latest.getState();
                if (result == MidtransSandbox.Result.CLOSED) {
                    dao.closePayment(latest);
                    return "CLOSED";
                }
                dao.verifyPayment(latest);
                return "VERIFIED";
            });
            if (!"VERIFIED".equals(persisted)) return persisted;
        }

        // lockUser + pengecekan status ulang mencegah dua POST mencatat dua penjualan.
        return ShopDAO.transaction(user, true, dao -> {
            ShopPayment latest = load(dao, user, orderId);
            if (!"VERIFIED".equals(latest.getState())) return latest.getState();
            new ShoppingManager(dao, user).recordPaidOrder(user, latest);
            return "PAID";
        });
    }
}
