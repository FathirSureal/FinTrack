package service;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Scanner;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;
import model.JDBC;

// Membuat tabel yang belum ada dari schema.sql saat aplikasi mulai
@WebListener
public class SchemaInitializer implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent event) {
        try (InputStream in = getClass().getResourceAsStream("/schema.sql");
             Scanner scanner = new Scanner(in, "UTF-8");
             Connection conn = JDBC.getConnection()) {

            if (conn == null) {
                System.out.println("Skema tidak dibuat: koneksi database gagal.");
                return;
            }

            // Setiap perintah diakhiri titik koma di ujung baris
            scanner.useDelimiter(";\\s*\\n");
            try (Statement statement = conn.createStatement()) {
                while (scanner.hasNext()) {
                    String sql = scanner.next().replaceAll("(?m)^--.*$", "").trim();
                    if (!sql.isEmpty()) {
                        statement.execute(sql);
                    }
                }
            }
            System.out.println("Skema database siap.");

        } catch (SQLException | IOException e) {
            System.out.println("Gagal membuat skema database: " + e.getMessage());
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent event) {
    }
}
