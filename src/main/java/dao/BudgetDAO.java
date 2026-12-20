package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Budget;
import model.JDBC;
import model.Category;
import java.math.BigDecimal;
import java.time.YearMonth;
import java.sql.Date;

public class BudgetDAO {
    private static final String MONTH_FILTER =
            " AND start_date <= LAST_DAY(CURRENT_DATE) AND end_date >= DATE_FORMAT(CURRENT_DATE, '%Y-%m-01')";
    private static final String JOIN_MONTH_FILTER =
            " AND b.start_date <= LAST_DAY(CURRENT_DATE) AND b.end_date >= DATE_FORMAT(CURRENT_DATE, '%Y-%m-01')";

    // 1. Mengambil total budget bulanan user
    public double getTotalBudgetByUser(int userId) {
        // Fungsi SUM() otomatis akan menjumlahkan semua kategori yang user_id nya sama
        String sql = "SELECT SUM(category_budget) FROM budgets " +
                "WHERE user_id = ?" + MONTH_FILTER;

        try (Connection conn = JDBC.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, userId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getDouble(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0.0;
    }

    // 2. Mengambil total pengeluaran user berdasarkan kategori yang punya budget
    public double getSpentAmountByUser(int userId) {

        String sql = "SELECT COALESCE(SUM(t.amount), 0) AS total_spent " +
                "FROM transactions t " +
                "INNER JOIN budgets b ON t.category_id = b.category_id " +
                "WHERE t.user_id = ? " +
                "AND b.user_id = ? " +
                "AND t.transaction_type = 'expense' " +
                "AND DATE(t.transaction_date) BETWEEN b.start_date AND b.end_date" + JOIN_MONTH_FILTER;

        double totalSpent = 0.0;

        try (Connection conn = JDBC.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, userId);
            stmt.setInt(2, userId);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    totalSpent = rs.getDouble("total_spent");
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return totalSpent;
    }

    // 3. Menambahkan budget
    public boolean addBudget(Budget budget) {
        // PERBAIKAN: Menyesuaikan jumlah parameter VALUES(?) menjadi 6 sesuai jumlah kolom
        String sql = "INSERT INTO budgets (user_id, category_id, category_budget, threshold, start_date, end_date) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conn = JDBC.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, budget.getUserId());
            stmt.setInt(2, budget.getCategoryId());
            // PERBAIKAN: total_budget dihapus, langsung menggunakan category_budget
            stmt.setDouble(3, budget.getCategoryBudget());
            stmt.setDouble(4, budget.getThreshold());
            stmt.setDate(5, budget.getStartDate());
            stmt.setDate(6, budget.getEndDate());

            int rowsInserted = stmt.executeUpdate();
            return rowsInserted > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 4. Mengambil semua list budget milik user (Dibutuhkan oleh Servlet untuk Looping Kartu)
    public List<Budget> getAllBudgetsByUser(int userId) {
        List<Budget> list = new ArrayList<>();
        String sql = "SELECT * FROM budgets WHERE user_id = ?" + MONTH_FILTER;

        try (Connection conn = JDBC.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, userId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Budget b = new Budget();
                    b.setBudgetId(rs.getInt("budget_id"));
                    b.setCategoryId(rs.getInt("category_id"));
                    b.setCategoryBudget(rs.getDouble("category_budget"));
                    b.setThreshold(rs.getDouble("threshold"));
                    // Anda juga bisa set start_date dan end_date jika diperlukan
                    list.add(b);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // 5. Mengambil pengeluaran per kategori sesuai periode budget
    public double getSpentAmountByCategory(int userId, int categoryId) {

        String sql = "SELECT COALESCE(SUM(t.amount), 0) AS total_spent " +
                "FROM transactions t " +
                "INNER JOIN budgets b ON t.category_id = b.category_id " +
                "WHERE t.user_id = ? " +
                "AND b.user_id = ? " +
                "AND t.category_id = ? " +
                "AND b.category_id = ? " +
                "AND t.transaction_type = 'expense' " +
                "AND DATE(t.transaction_date) BETWEEN b.start_date AND b.end_date" + JOIN_MONTH_FILTER;

        try (Connection conn = JDBC.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, userId);
            stmt.setInt(2, userId);
            stmt.setInt(3, categoryId);
            stmt.setInt(4, categoryId);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getDouble("total_spent");
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0.0;
    }

    // 6. Method untuk menghapus budget berdasarkan budget_id
    public boolean deleteBudget(int budgetId, int userId) {
        String sql = "DELETE FROM budgets WHERE budget_id = ? AND user_id = ?";
        try (Connection conn = JDBC.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, budgetId);
            stmt.setInt(2, userId);
            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 7. Method untuk mengedit/memperbarui budget
    public boolean updateBudget(Budget budget) {

        String sql = "UPDATE budgets SET category_budget = ?, threshold = ? WHERE budget_id = ? AND user_id = ?";

        try (Connection conn = JDBC.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            // PERBAIKAN: Index disesuaikan setelah total_budget dihapus
            stmt.setDouble(1, budget.getCategoryBudget());
            stmt.setDouble(2, budget.getThreshold());
            stmt.setInt(3, budget.getBudgetId());
            stmt.setInt(4, budget.getUserId());

            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Data agregat untuk satu permintaan. Tidak memerlukan tabel atau file model tambahan.
    public static final class Summary {
        public final Category category;
        public final BigDecimal income, allocated, previousExpense, currentExpense;

        private Summary(Category category, BigDecimal income, BigDecimal allocated,
                        BigDecimal previousExpense, BigDecimal currentExpense) {
            this.category = category;
            this.income = income;
            this.allocated = allocated;
            this.previousExpense = previousExpense;
            this.currentExpense = currentExpense;
        }

        public BigDecimal remaining() {
            return income.subtract(allocated);
        }
    }

    // Ringkasan hanya untuk user yang login dan kategori yang dipilih.
    public Summary getRecommendationContext(int userId, int categoryId, YearMonth month) {
        try (Connection con = open()) {
            return readContext(con, userId, categoryId, month, false);
        } catch (SQLException e) {
            throw new IllegalStateException("Gagal membaca transaksi dan budget.", e);
        }
    }

    private Connection open() throws SQLException {
        Connection con = JDBC.getConnection();
        if (con == null) throw new SQLException("Koneksi database tidak tersedia.");
        return con;
    }

    private Summary readContext(Connection con, int user, int category, YearMonth month,
                                      boolean lock) throws SQLException {
        Date start = Date.valueOf(month.atDay(1));
        Date next = Date.valueOf(month.plusMonths(1).atDay(1));
        String suffix = lock ? " FOR UPDATE" : "";
        String name;
        try (PreparedStatement ps = con.prepareStatement(
                "SELECT name FROM categories WHERE category_id=? AND type='expense'" + suffix)) {
            ps.setInt(1, category);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) throw new IllegalArgumentException("Pilih kategori pengeluaran yang tersedia.");
                name = rs.getString(1);
            }
        }
        BigDecimal allocated = BigDecimal.ZERO;
        try (PreparedStatement ps = con.prepareStatement(
                "SELECT category_id, category_budget FROM budgets WHERE user_id=? "
                + "AND start_date < ? AND end_date >= ?" + suffix)) {
            ps.setInt(1, user);
            ps.setDate(2, next);
            ps.setDate(3, start);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    if (rs.getInt(1) == category) {
                        throw new IllegalArgumentException("Kategori ini sudah memiliki budget bulan ini.");
                    }
                    BigDecimal amount = rs.getBigDecimal(2);
                    if (amount != null) allocated = allocated.add(amount.max(BigDecimal.ZERO));
                }
            }
        }
        String totals = "SELECT "
                + "COALESCE(SUM(CASE WHEN transaction_type='income' AND transaction_date>=? THEN amount ELSE 0 END),0), "
                + "COALESCE(SUM(CASE WHEN transaction_type='expense' AND transaction_date<? THEN amount ELSE 0 END),0), "
                + "COALESCE(SUM(CASE WHEN transaction_type='expense' AND transaction_date>=? THEN amount ELSE 0 END),0) "
                + "FROM transactions WHERE user_id=? AND transaction_date>=? AND transaction_date<? "
                + "AND (transaction_type='income' OR category_id=?)";
        try (PreparedStatement ps = con.prepareStatement(totals)) {
            ps.setDate(1, start);
            ps.setDate(2, start);
            ps.setDate(3, start);
            ps.setInt(4, user);
            ps.setDate(5, Date.valueOf(month.minusMonths(1).atDay(1)));
            ps.setDate(6, next);
            ps.setInt(7, category);
            try (ResultSet rs = ps.executeQuery()) {
                rs.next();
                return new Summary(new Category(category, name, "expense"), rs.getBigDecimal(1),
                        allocated, rs.getBigDecimal(2), rs.getBigDecimal(3));
            }
        }
    }

    // Transaksi singkat hanya saat pengguna menekan Terapkan. Tidak menunggu Gemini.
    public boolean applyBudget(Budget b, double income) {
        if (b == null || !Double.isFinite(income) || income <= 0
                || !Double.isFinite(b.getCategoryBudget()) || b.getCategoryBudget() <= 0
                || !Double.isFinite(b.getThreshold()) || b.getThreshold() <= 0 || b.getThreshold() > 100) {
            return false;
        }
        YearMonth month = YearMonth.now();
        if (!Date.valueOf(month.atDay(1)).equals(b.getStartDate())
                || !Date.valueOf(month.atEndOfMonth()).equals(b.getEndDate())) return false;
        BigDecimal value = BigDecimal.valueOf(b.getCategoryBudget());
        try (Connection con = open()) {
            con.setAutoCommit(false);
            try {
                // Serialisasi penerapan dua usulan dari sesi berbeda untuk akun yang sama.
                try (PreparedStatement ps = con.prepareStatement(
                        "SELECT user_id FROM users WHERE user_id=? FOR UPDATE")) {
                    ps.setInt(1, b.getUserId());
                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) throw new IllegalStateException("Akun sudah tidak tersedia.");
                    }
                }
                Summary now = readContext(con, b.getUserId(), b.getCategoryId(), month, true);
                if (!YearMonth.now().equals(month)
                        || now.income.compareTo(BigDecimal.valueOf(income)) != 0
                        || value.compareTo(now.remaining()) > 0) {
                    con.rollback();
                    return false;
                }
                try (PreparedStatement ps = con.prepareStatement(
                        "INSERT INTO budgets (user_id,category_id,category_budget,threshold,start_date,end_date) "
                        + "VALUES (?,?,?,?,?,?)")) {
                    ps.setInt(1, b.getUserId());
                    ps.setInt(2, b.getCategoryId());
                    ps.setBigDecimal(3, value);
                    ps.setDouble(4, b.getThreshold());
                    ps.setDate(5, b.getStartDate());
                    ps.setDate(6, b.getEndDate());
                    if (ps.executeUpdate() != 1) throw new SQLException("Insert gagal");
                }
                con.commit();
                return true;
            } catch (SQLException | RuntimeException ex) {
                con.rollback();
                throw ex;
            }
        } catch (SQLException ex) {
            if (ex.getErrorCode() == 1062) {
                throw new IllegalStateException("Kategori sudah tersimpan. Jika berasal dari bulan lalu, periksa indeks budget bulanan.", ex);
            }
            throw new IllegalStateException("Budget gagal disimpan. Periksa koneksi database.", ex);
        }
    }
}