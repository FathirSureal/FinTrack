package dao;

import model.*;
import com.google.gson.Gson;
import com.google.gson.JsonParseException;
import java.math.BigDecimal;
import java.sql.*;
import java.time.LocalDateTime;
import java.util.*;

public class ShopDAO {
    private static final Gson JSON = new Gson();
    private final Connection db;

    private ShopDAO(Connection db) {
        this.db = db;
    }

    @FunctionalInterface
    public interface Work<T> {
        T run(ShopDAO dao) throws SQLException;
    }

    // Satu koneksi untuk semua operasi dalam satu permintaan.
    public static <T> T transaction(User user, boolean write, Work<T> work)
            throws SQLException {
        try (Connection db = JDBC.getConnection()) {
            if (db == null) {
                throw new SQLException("Koneksi ke fintrack_db gagal.");
            }
            db.setAutoCommit(false);
            try {
                ShopDAO dao = new ShopDAO(db);
                if (write) {
                    dao.lockUser(user.getUserID());
                }
                T value = work.run(dao);
                db.commit();
                return value;
            } catch (SQLException | RuntimeException ex) {
                try {
                    db.rollback();
                } catch (SQLException rollbackError) {
                    ex.addSuppressed(rollbackError);
                }
                throw ex;
            }
        }
    }

    // Dua permintaan dari akun yang sama tidak boleh membuat dua cart aktif.
    private void lockUser(int userId) throws SQLException {
        String sql = "SELECT user_id FROM users WHERE user_id=? FOR UPDATE";
        try (PreparedStatement ps = db.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) {
                    throw new IllegalArgumentException("Silakan masuk kembali.");
                }
            }
        }
    }

    public Map<String, Product> loadProducts() throws SQLException {
        Map<String, Product> products = new LinkedHashMap<>();
        Map<Integer, Bank> banks = new HashMap<>();
        String sql = "SELECT p.product_id,p.product_name,p.unit,p.unit_price,"
                + "p.min_stock,p.stock,b.bank_id,b.bank_name "
                + "FROM products p JOIN banks b ON b.bank_id=p.bank_id "
                + "ORDER BY p.product_id";
        try (PreparedStatement ps = db.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                int bankId = rs.getInt("bank_id");
                Bank bank = banks.get(bankId);
                if (bank == null) {
                    bank = new Bank(bankId, rs.getString("bank_name"), null);
                    banks.put(bankId, bank);
                }
                Product p = new Product(rs.getString("product_id"),
                        rs.getString("product_name"), rs.getString("unit"),
                        rs.getBigDecimal("unit_price"), rs.getInt("min_stock"),
                        rs.getInt("stock"), bank);
                products.put(p.getProductId(), p);
            }
        }
        return products;
    }

    private Product lookup(ResultSet rs, Map<String, Product> products)
            throws SQLException {
        Product p = products.get(rs.getString("product_id"));
        if (p == null) {
            throw new SQLException("Produk pada detail tidak ditemukan.");
        }
        return p;
    }

    public Cart loadCart(User user, Map<String, Product> products) throws SQLException {
        int id = 0;
        LocalDateTime created = null;
        List<CartDetail> items = new ArrayList<>();
        // Skema lama mengizinkan beberapa cart. Yang terbaru menjadi cart aktif.
        String sql = "SELECT cart_id,created_at FROM carts WHERE user_id=? "
                + "ORDER BY cart_id DESC LIMIT 1";
        try (PreparedStatement ps = db.prepareStatement(sql)) {
            ps.setInt(1, user.getUserID());
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    id = rs.getInt("cart_id");
                    created = rs.getTimestamp("created_at").toLocalDateTime();
                }
            }
        }
        if (id != 0) {
            String detail = "SELECT product_id,quantity FROM cart_details "
                    + "WHERE cart_id=? ORDER BY product_id";
            try (PreparedStatement ps = db.prepareStatement(detail)) {
                ps.setInt(1, id);
                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        items.add(new CartDetail(lookup(rs, products), rs.getInt("quantity")));
                    }
                }
            }
        }
        return new Cart(id, user, created, items);
    }

    public List<Favorite> loadFavorites(User user, Map<String, Product> products)
            throws SQLException {
        List<Favorite> result = new ArrayList<>();
        String sql = "SELECT product_id,added_at FROM favorites WHERE user_id=? "
                + "ORDER BY added_at DESC";
        try (PreparedStatement ps = db.prepareStatement(sql)) {
            ps.setInt(1, user.getUserID());
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    result.add(new Favorite(user, lookup(rs, products),
                            rs.getTimestamp("added_at").toLocalDateTime()));
                }
            }
        }
        return result;
    }
public Profile loadShippingProfile(User user) throws SQLException {
    Profile profile = new Profile();
    profile.setUserId(user.getUserID());
    profile.setUsername(user.getUsername());

    String sql = "SELECT full_name,phone_number,address "
            + "FROM profiles WHERE user_id=?";

    try (PreparedStatement ps = db.prepareStatement(sql)) {
        ps.setInt(1, user.getUserID());

        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                profile.setFullName(cleanField(rs.getString("full_name")));
                profile.setPhoneNumber(cleanField(rs.getString("phone_number")));
                profile.setAddress(cleanField(rs.getString("address")));
            }
        }
    }
    return profile;
}

private static String cleanField(String value) {
    if (value == null || value.codePoints().allMatch(c ->
            Character.isWhitespace(c) || Character.isSpaceChar(c))) {
        return null;
    }
    return value.trim();
}
    public List<Sale> loadHistory(User user, Map<String, Product> products)
            throws SQLException {
        Map<Integer, Sale> sales = new LinkedHashMap<>();
        String sql = "SELECT s.sale_id,s.sale_date,s.shipping_status,"
        + "d.product_id,d.quantity,d.sale_price "
        + "FROM sales s JOIN sale_details d ON d.sale_id=s.sale_id "
        + "WHERE s.user_id=? ORDER BY s.sale_id DESC,d.product_id";
        try (PreparedStatement ps = db.prepareStatement(sql)) {
            ps.setInt(1, user.getUserID());
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    int id = rs.getInt("sale_id");
                    Sale sale = sales.get(id);
                    if (sale == null) {
                        sale = new Sale(id, user, rs.getTimestamp("sale_date").toLocalDateTime(),rs.getString("shipping_status")
);
                        sales.put(id, sale);
                    }
                    sale.addDetail(new SaleDetail(lookup(rs, products), rs.getInt("quantity"),
                            rs.getBigDecimal("sale_price")));
                }
            }
        }
        return new ArrayList<>(sales.values());
    }
    // Menggabungkan seluruh pembayaran dan penjualan pengguna
public List<OrderHistoryItem> loadOrderHistory(User user, List<Sale> sales)
        throws SQLException {

    Map<Integer, Sale> unmatched = new LinkedHashMap<>();

    for (Sale sale : sales) {
        if (sale.getUser().getUserID() == user.getUserID()) {
            unmatched.put(sale.getSaleId(), sale);
        }
    }

    List<OrderHistoryItem> history = new ArrayList<>();

    String sql = "SELECT order_id, state, created_at, gross_amount, items_json, sale_id "
            + "FROM shop_payments WHERE user_id=? "
            + "ORDER BY started_ms DESC, order_id DESC";

    try (PreparedStatement ps = db.prepareStatement(sql)) {
        ps.setInt(1, user.getUserID());

        try (ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {

                int saleId = rs.getInt("sale_id");

                Sale sale = rs.wasNull()
                        ? null
                        : unmatched.remove(saleId);

                history.add(new OrderHistoryItem(
                        rs.getString("order_id"),
                        rs.getString("state"),
                        rs.getTimestamp("created_at").toLocalDateTime(),
                        rs.getBigDecimal("gross_amount"),
                        readHistoryLines(rs.getString("items_json")),
                        sale));
            }
        }
    }

    // Tetap menampilkan transaksi lama
    for (Sale sale : unmatched.values()) {
        history.add(new OrderHistoryItem(sale));
    }

    // Urutkan berdasarkan waktu terbaru
    history.sort(Comparator.comparing(
            OrderHistoryItem::getCreatedAt).reversed());

    return history;
}
private ShopPayment.Line[] readHistoryLines(String json) {
    try {
        ShopPayment.Line[] lines =
                JSON.fromJson(json, ShopPayment.Line[].class);

        if (lines != null) {
            for (ShopPayment.Line line : lines) {
                if (line == null
                        || line.getPrice() == null
                        || line.getQuantity() <= 0) {

                    return new ShopPayment.Line[0];
                }
            }

            return lines;
        }

    } catch (JsonParseException e) {
        // Detail rusak tidak menghilangkan seluruh riwayat
    }

    return new ShopPayment.Line[0];
}

    private int insertAndGetId(String sql, Object... values) throws SQLException {
        try (PreparedStatement ps = db.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            for (int i = 0; i < values.length; i++) {
                ps.setObject(i + 1, values[i]);
            }
            ps.executeUpdate();
            try (ResultSet keys = ps.getGeneratedKeys()) {
                if (keys.next()) {
                    return keys.getInt(1);
                }
                throw new SQLException("ID hasil INSERT tidak ditemukan.");
            }
        }
    }

    private int update(String sql, Object... values) throws SQLException {
        try (PreparedStatement ps = db.prepareStatement(sql)) {
            for (int i = 0; i < values.length; i++) {
                ps.setObject(i + 1, values[i]);
            }
            return ps.executeUpdate();
        }
    }

    public Cart createCart(User user) throws SQLException {
        int id = insertAndGetId("INSERT INTO carts (user_id) VALUES (?)", user.getUserID());
        return new Cart(id, user, LocalDateTime.now(), Collections.emptyList());
    }

    public void saveItem(Cart cart, CartDetail item) throws SQLException {
        update("INSERT INTO cart_details (cart_id,product_id,quantity) VALUES (?,?,?) "
                + "ON DUPLICATE KEY UPDATE quantity=?",
                cart.getCartId(), item.getProduct().getProductId(),
                item.getQuantity(), item.getQuantity());
    }

    public void removeItem(Cart cart, Product p) throws SQLException {
        update("DELETE FROM cart_details WHERE cart_id=? AND product_id=?",
                cart.getCartId(), p.getProductId());
    }

    public void clearCart(Cart cart) throws SQLException {
        update("DELETE FROM cart_details WHERE cart_id=?", cart.getCartId());
    }

    public void addFavorite(User user, Product p) throws SQLException {
        update("INSERT INTO favorites (user_id,product_id) VALUES (?,?)",
                user.getUserID(), p.getProductId());
    }

    public void removeFavorite(User user, Product p) throws SQLException {
        update("DELETE FROM favorites WHERE user_id=? AND product_id=?",
                user.getUserID(), p.getProductId());
    }

    // Cek kepemilikan dan saldo saat memotongnya, walau saldo di layar sudah berubah.
    public void debitWallet(User user, int accountId, BigDecimal amount) throws SQLException {
        if (amount.signum() <= 0) {
            throw new IllegalArgumentException("Total belanja harus lebih dari nol.");
        }
        int changed = update("UPDATE account_wallets SET balance=balance-? "
                + "WHERE account_id=? AND user_id=? AND balance>=?",
                amount, accountId, user.getUserID(), amount);
        if (changed != 1) {
            throw new IllegalArgumentException("Saldo tidak cukup atau dompet tidak tersedia.");
        }
    }

    private int shoppingCategoryId() throws SQLException {
        String sql = "SELECT category_id FROM categories "
                + "WHERE name='Shopping' AND type='expense' LOCK IN SHARE MODE";
        try (PreparedStatement ps = db.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (!rs.next()) {
                throw new IllegalArgumentException(
                        "Tambahkan kategori Shopping bertipe Expense sebelum checkout.");
            }
            return rs.getInt("category_id");
        }
    }

    // Satu expense per pesanan. Gunakan koneksi checkout dan waktu penjualan yang sama.
    public void recordShoppingExpense(Sale sale, int accountId, String orderId) throws SQLException {
        int userId = sale.getUser().getUserID();
        int categoryId = shoppingCategoryId();
        int inserted = update("INSERT INTO transactions "
                + "(user_id, account_id, category_id, transaction_name, amount, "
                + "transaction_type, transaction_date, note) "
                + "SELECT user_id, ?, ?, ?, total, 'expense', sale_date, ? "
                + "FROM sales WHERE sale_id=? AND user_id=? AND total=?",
                accountId, categoryId, "E-Money Shop #" + sale.getSaleId(),
                "Midtrans " + orderId, sale.getSaleId(), userId, sale.getTotal());
        if (inserted != 1) {
            throw new SQLException("Pengeluaran tidak cocok dengan pesanan.");
        }
        new NotificationDAO().checkBudgetAfterExpense(db, userId, categoryId);
    }

    public Sale createSale(User user, BigDecimal total) throws SQLException {
    String status = "SHIPPED";

    int id = insertAndGetId(
            "INSERT INTO sales (user_id,total,shipping_status) VALUES (?,?,?)",
            user.getUserID(), total, status);

    return new Sale(id, user, LocalDateTime.now(), status);
}
public boolean confirmReceipt(User user, int saleId) throws SQLException {
    return update("UPDATE sales SET shipping_status='COMPLETED' "
            + "WHERE sale_id=? AND user_id=? AND shipping_status='SHIPPED'",
            saleId, user.getUserID()) == 1;
}

    public void saveSaleDetail(Sale sale, SaleDetail detail) throws SQLException {
        Product p = detail.getProduct();
        int qty = detail.getQuantity();
        // Gunakan harga yang sudah dibayar, lalu cek ulang stok terkini.
        int changed = update("UPDATE products SET stock=stock-? "
                + "WHERE product_id=? AND stock>=?",
                qty, p.getProductId(), qty);
        if (changed != 1) {
            throw new IllegalArgumentException("Stok produk berubah. Periksa stok terlebih dahulu.");
        }
        update("INSERT INTO sale_details (sale_id,product_id,quantity,sale_price) "
                + "VALUES (?,?,?,?)", sale.getSaleId(), p.getProductId(), qty, detail.getSalePrice());
    }

    // Semua perubahan dilakukan di dalam transaction(user, true, ...) yang mengunci users.
    public void validatePayment(User user, int accountId, BigDecimal amount) throws SQLException {

    if (loadShippingProfile(user).getAddress() == null) {
        throw new IllegalArgumentException(
                "Lengkapi alamat di Profile sebelum checkout, lalu kembali ke Cart.");
    }

        shoppingCategoryId();
        String sql = "SELECT balance FROM account_wallets WHERE user_id=? AND account_id=? FOR UPDATE";
        try (PreparedStatement ps = db.prepareStatement(sql)) {
            ps.setInt(1, user.getUserID());
            ps.setInt(2, accountId);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next() || rs.getBigDecimal(1).compareTo(amount) < 0) {
                    throw new IllegalArgumentException("Saldo tidak cukup atau dompet tidak tersedia.");
                }
            }
        }
    }

    public void insertPayment(ShopPayment p) throws SQLException {
        update("INSERT INTO shop_payments "
                + "(order_id,user_id,active_user,account_id,cart_id,gross_amount,items_json,state,started_ms) "
                + "VALUES (?,?,?,?,?,?,?,'CREATING',?)",
                p.getOrderId(), p.getUserId(), p.getUserId(), p.getAccountId(), p.getCartId(),
                p.getAmount(), JSON.toJson(p.getLines()), p.getStartedMs());
    }

    public ShopPayment activePayment(User user) throws SQLException {
        return findPayment(user, null);
    }

    public ShopPayment findPayment(User user, String orderId) throws SQLException {
        String sql = "SELECT order_id,user_id,account_id,cart_id,gross_amount,items_json,state,"
                + "started_ms,snap_token,redirect_url FROM shop_payments WHERE user_id=? AND "
                + (orderId == null ? "active_user=?" : "order_id=?");
        try (PreparedStatement ps = db.prepareStatement(sql)) {
            ps.setInt(1, user.getUserID());
            if (orderId == null) ps.setInt(2, user.getUserID());
            else ps.setString(2, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) return null;
                ShopPayment.Line[] lines;
                try {
                    lines = JSON.fromJson(rs.getString("items_json"), ShopPayment.Line[].class);
                } catch (JsonParseException e) {
                    throw new SQLException("Detail pesanan rusak.", e);
                }
                if (lines == null || lines.length == 0) throw new SQLException("Detail pesanan kosong.");
                return new ShopPayment(rs.getString("order_id"), rs.getInt("user_id"),
                        rs.getInt("account_id"), rs.getInt("cart_id"), rs.getBigDecimal("gross_amount"),
                        lines, rs.getString("state"), rs.getLong("started_ms"),
                        rs.getString("snap_token"), rs.getString("redirect_url"));
            }
        }
    }

    public void readyPayment(ShopPayment p, String token, String url) throws SQLException {
        int n = update("UPDATE shop_payments SET state='PENDING',snap_token=?,redirect_url=? "
                + "WHERE order_id=? AND active_user=? AND state='CREATING'",
                token, url, p.getOrderId(), p.getUserId());
        if (n != 1) throw new SQLException("Gagal menyimpan tautan pembayaran.");
    }

    public void closePayment(ShopPayment p) throws SQLException {
        // Tidak bisa membatalkan tagihan yang sudah terverifikasi.
        update("UPDATE shop_payments SET state='CLOSED',active_user=NULL,snap_token=NULL,"
                + "redirect_url=NULL WHERE order_id=? AND active_user=? AND state=? "
                + "AND state IN ('CREATING','PENDING')", p.getOrderId(), p.getUserId(), p.getState());
    }

    public void verifyPayment(ShopPayment p) throws SQLException {
        int n = update("UPDATE shop_payments SET state='VERIFIED',snap_token=NULL,redirect_url=NULL "
                + "WHERE order_id=? AND active_user=? AND state='PENDING'",
                p.getOrderId(), p.getUserId());
        if (n != 1) throw new SQLException("Status verifikasi berubah.");
    }

    public void finishPayment(ShopPayment p, Sale sale) throws SQLException {
        int n = update("UPDATE shop_payments SET state='PAID',active_user=NULL,sale_id=? "
                + "WHERE order_id=? AND active_user=? AND state='VERIFIED' AND sale_id IS NULL",
                sale.getSaleId(), p.getOrderId(), p.getUserId());
        if (n != 1) throw new SQLException("Pesanan sudah diproses atau belum dibayar.");
    }
}
