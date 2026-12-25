package model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class JDBC {

    // Pakai environment variable kalau ada, kalau tidak pakai nilai lokal
    private static final String HOST = env("MYSQLHOST", "localhost");
    private static final String PORT = env("MYSQLPORT", "3306");
    private static final String DATABASE_NAME = env("MYSQLDATABASE", "fintrack_db");
    private static final String USERNAME = env("MYSQLUSER", "root");
    private static final String PASSWORD = env("MYSQLPASSWORD", "");

    private static final String CONNECTION_URL =
            "jdbc:mysql://" + HOST + ":" + PORT + "/" + DATABASE_NAME;

    private static String env(String name, String fallback) {
        String value = System.getenv(name);
        return (value == null || value.isEmpty()) ? fallback : value;
    }

    public static Connection getConnection() {
        Connection connection = null;
        try {
            // Wajib ada agar Tomcat mengenali driver-nya
            Class.forName("com.mysql.cj.jdbc.Driver");
            connection = DriverManager.getConnection(CONNECTION_URL, USERNAME, PASSWORD);
        } catch (ClassNotFoundException e) {
            System.out.println("Driver tidak ditemukan: " + e.getMessage());
        } catch (SQLException e) {
            System.out.println("Gagal konek DB: " + e.getMessage());
        }
        return connection;
    }

    public static void main(String[] args) {
        try (Connection conn = getConnection()) {
            System.out.println(conn != null ? "Koneksi ke MySQL berhasil!" : "Koneksi gagal!");
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
