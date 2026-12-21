-- FinTrack | Instalasi demo lokal untuk phpMyAdmin (MariaDB atau MySQL)
-- Impor file ini sekali dari tab Import. Nama database mengikuti JDBC.java.
-- Tersedia dua akun uji, admin dan chika. Gunakan hanya untuk demonstrasi lokal.
-- Jika fintrack_db sudah berisi tabel, instalasi dilewati agar data lama tetap utuh.
-- Untuk menguji di database terpisah, ganti nama database dalam CREATE DATABASE
-- dan USE di bawah, lalu sesuaikan DATABASE_NAME pada salinan proyek lokal.
-- Prosedur pemasangan dihapus setelah selesai. Tidak ada tabel yang dihapus.

SET NAMES utf8mb4;
CREATE DATABASE IF NOT EXISTS `fintrack_db`
  DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `fintrack_db`;

DELIMITER $$
CREATE PROCEDURE `_ft_install_local_demo_2u_b7106e`()
SQL SECURITY INVOKER
BEGIN
  DECLARE v_now DATETIME;
  DECLARE v_first DATE;
  DECLARE v_prev DATE;
  DECLARE v_last DATE;
  DECLARE v_span INT;
  DECLARE v_t1, v_t2, v_t3, v_t4, v_t5, v_t6, v_t7, v_t8 DATETIME;
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;

  IF EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE()) THEN
    SELECT 'Dilewati. Database telah berisi tabel. Tidak ada data yang diubah.' AS `status`;
  ELSE
    -- Skema dan relasi mengikuti ekspor FinTrack. Tabel induk dibuat lebih dahulu.
    CREATE TABLE `users` (
      `user_id` int NOT NULL AUTO_INCREMENT,
      `username` varchar(100) DEFAULT NULL,
      `email` varchar(30) DEFAULT NULL,
      `password` varchar(255) DEFAULT NULL,
      PRIMARY KEY (`user_id`),
      UNIQUE KEY `Unique_users_email` (`email`)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

    CREATE TABLE `profiles` (
      `profile_id` int NOT NULL AUTO_INCREMENT,
      `user_id` int NOT NULL,
      `full_name` varchar(50) DEFAULT NULL,
      `phone_number` varchar(30) DEFAULT NULL,
      `address` varchar(30) DEFAULT NULL,
      PRIMARY KEY (`profile_id`),
      UNIQUE KEY `user_id` (`user_id`),
      CONSTRAINT `profiles_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

    CREATE TABLE `categories` (
      `category_id` int NOT NULL AUTO_INCREMENT,
      `name` varchar(50) NOT NULL,
      `type` enum('income','expense') NOT NULL,
      PRIMARY KEY (`category_id`),
      UNIQUE KEY `Unique_category_name_type` (`name`,`type`)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

    CREATE TABLE `account_wallets` (
      `account_id` int NOT NULL AUTO_INCREMENT,
      `user_id` int NOT NULL,
      `account_name` varchar(100) NOT NULL,
      `balance` decimal(18,2) NOT NULL DEFAULT 0.00,
      PRIMARY KEY (`account_id`),
      KEY `user_id` (`user_id`),
      CONSTRAINT `account_wallets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

    CREATE TABLE `physical_wallet` (
      `account_id` int NOT NULL,
      `account_number` varchar(20) DEFAULT NULL,
      `provider_name` varchar(50) NOT NULL DEFAULT 'Cash',
      PRIMARY KEY (`account_id`),
      CONSTRAINT `physical_wallet_ibfk_1` FOREIGN KEY (`account_id`) REFERENCES `account_wallets` (`account_id`) ON DELETE CASCADE
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

    CREATE TABLE `ewallet` (
      `account_id` int NOT NULL,
      `provider_name` varchar(50) NOT NULL,
      `account_number` varchar(20) DEFAULT NULL,
      PRIMARY KEY (`account_id`),
      UNIQUE KEY `Unique_wallet` (`account_id`,`provider_name`,`account_number`),
      CONSTRAINT `ewallet_ibfk_1` FOREIGN KEY (`account_id`) REFERENCES `account_wallets` (`account_id`) ON DELETE CASCADE
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

    CREATE TABLE `transactions` (
      `transaction_id` int NOT NULL AUTO_INCREMENT,
      `user_id` int NOT NULL,
      `account_id` int NOT NULL,
      `category_id` int NOT NULL,
      `transaction_name` varchar(100) DEFAULT NULL,
      `amount` decimal(18,2) NOT NULL,
      `transaction_type` enum('income','expense') NOT NULL,
      `transaction_date` datetime DEFAULT CURRENT_TIMESTAMP,
      `note` varchar(50) DEFAULT NULL,
      PRIMARY KEY (`transaction_id`),
      KEY `user_id` (`user_id`),
      KEY `account_id` (`account_id`),
      KEY `category_id` (`category_id`),
      CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
      CONSTRAINT `transactions_ibfk_2` FOREIGN KEY (`account_id`) REFERENCES `account_wallets` (`account_id`) ON DELETE CASCADE,
      CONSTRAINT `transactions_ibfk_3` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

    CREATE TABLE `budgets` (
      `budget_id` int NOT NULL AUTO_INCREMENT,
      `user_id` int NOT NULL,
      `category_id` int DEFAULT NULL,
      `category_budget` decimal(18,2) DEFAULT NULL,
      `threshold` decimal(5,2) NOT NULL,
      `start_date` date NOT NULL,
      `end_date` date NOT NULL,
      PRIMARY KEY (`budget_id`),
      UNIQUE KEY `Unique_budget_user_category` (`user_id`,`category_id`),
      KEY `category_id` (`category_id`),
      CONSTRAINT `budgets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
      CONSTRAINT `budgets_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON DELETE SET NULL
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

    CREATE TABLE `notifications` (
      `notification_id` int NOT NULL AUTO_INCREMENT,
      `user_id` int NOT NULL,
      `budget_id` int NOT NULL,
      `message` varchar(50) NOT NULL,
      `notification_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
      `is_read` tinyint(1) NOT NULL DEFAULT 0,
      PRIMARY KEY (`notification_id`),
      KEY `user_id` (`user_id`),
      KEY `budget_id` (`budget_id`),
      CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
      CONSTRAINT `notifications_ibfk_2` FOREIGN KEY (`budget_id`) REFERENCES `budgets` (`budget_id`) ON DELETE CASCADE
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

    CREATE TABLE `reports` (
      `report_id` int NOT NULL AUTO_INCREMENT,
      `user_id` int NOT NULL,
      `account_id` int NOT NULL,
      `report_type` enum('daily','weekly','monthly') NOT NULL,
      `start_date` date NOT NULL,
      `end_date` date NOT NULL,
      `total_income` decimal(18,2) NOT NULL DEFAULT 0.00,
      `total_expense` decimal(18,2) NOT NULL DEFAULT 0.00,
      `ending_balance` decimal(18,2) NOT NULL DEFAULT 0.00,
      `generated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
      PRIMARY KEY (`report_id`),
      KEY `user_id` (`user_id`),
      KEY `account_id` (`account_id`),
      CONSTRAINT `reports_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
      CONSTRAINT `reports_ibfk_2` FOREIGN KEY (`account_id`) REFERENCES `account_wallets` (`account_id`) ON DELETE CASCADE
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

    CREATE TABLE `analysis` (
      `analysis_id` int NOT NULL AUTO_INCREMENT,
      `user_id` int NOT NULL,
      `start_date` date NOT NULL,
      `end_date` date NOT NULL,
      `total_expense` decimal(18,2) NOT NULL DEFAULT 0.00,
      `largest_category_id` int DEFAULT NULL,
      `average_expense` decimal(18,2) NOT NULL DEFAULT 0.00,
      `generated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
      PRIMARY KEY (`analysis_id`),
      KEY `user_id` (`user_id`),
      KEY `largest_category_id` (`largest_category_id`),
      CONSTRAINT `analysis_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
      CONSTRAINT `analysis_ibfk_2` FOREIGN KEY (`largest_category_id`) REFERENCES `categories` (`category_id`) ON DELETE SET NULL
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

    CREATE TABLE `analysis_category_percentage` (
      `id` int NOT NULL AUTO_INCREMENT,
      `analysis_id` int NOT NULL,
      `category_id` int NOT NULL,
      `percentage` decimal(5,2) NOT NULL DEFAULT 0.00,
      `total_amount` decimal(18,2) NOT NULL DEFAULT 0.00,
      PRIMARY KEY (`id`),
      UNIQUE KEY `Unique_analysis_category` (`analysis_id`,`category_id`),
      KEY `category_id` (`category_id`),
      CONSTRAINT `analysis_category_percentage_ibfk_1` FOREIGN KEY (`analysis_id`) REFERENCES `analysis` (`analysis_id`) ON DELETE CASCADE,
      CONSTRAINT `analysis_category_percentage_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON DELETE CASCADE
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

    CREATE TABLE `banks` (
      `bank_id` int NOT NULL AUTO_INCREMENT,
      `bank_name` varchar(50) NOT NULL,
      PRIMARY KEY (`bank_id`),
      UNIQUE KEY `bank_name` (`bank_name`)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

    CREATE TABLE `products` (
      `product_id` varchar(20) NOT NULL,
      `product_name` varchar(100) NOT NULL,
      `unit` varchar(20) NOT NULL,
      `unit_price` decimal(18,2) NOT NULL,
      `min_stock` int NOT NULL,
      `stock` int NOT NULL,
      `bank_id` int NOT NULL,
      PRIMARY KEY (`product_id`),
      KEY `bank_id` (`bank_id`),
      CONSTRAINT `products_ibfk_1` FOREIGN KEY (`bank_id`) REFERENCES `banks` (`bank_id`)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

    CREATE TABLE `favorites` (
      `user_id` int NOT NULL,
      `product_id` varchar(20) NOT NULL,
      `added_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
      PRIMARY KEY (`user_id`,`product_id`),
      KEY `product_id` (`product_id`),
      CONSTRAINT `favorites_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
      CONSTRAINT `favorites_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

    CREATE TABLE `carts` (
      `cart_id` int NOT NULL AUTO_INCREMENT,
      `user_id` int NOT NULL,
      `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
      PRIMARY KEY (`cart_id`),
      KEY `user_id` (`user_id`),
      CONSTRAINT `carts_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

    CREATE TABLE `cart_details` (
      `cart_id` int NOT NULL,
      `product_id` varchar(20) NOT NULL,
      `quantity` int NOT NULL,
      PRIMARY KEY (`cart_id`,`product_id`),
      KEY `product_id` (`product_id`),
      CONSTRAINT `cart_details_ibfk_1` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`cart_id`) ON DELETE CASCADE,
      CONSTRAINT `cart_details_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

    CREATE TABLE `sales` (
      `sale_id` int NOT NULL AUTO_INCREMENT,
      `sale_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
      `total` decimal(18,2) NOT NULL,
      `user_id` int NOT NULL,
      PRIMARY KEY (`sale_id`),
      KEY `user_id` (`user_id`),
      CONSTRAINT `sales_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

    CREATE TABLE `sale_details` (
      `sale_id` int NOT NULL,
      `product_id` varchar(20) NOT NULL,
      `quantity` int NOT NULL,
      `sale_price` decimal(18,2) NOT NULL,
      PRIMARY KEY (`sale_id`,`product_id`),
      KEY `product_id` (`product_id`),
      CONSTRAINT `sale_details_ibfk_1` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`sale_id`) ON DELETE CASCADE,
      CONSTRAINT `sale_details_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

    CREATE TABLE `shop_payments` (
      `order_id` varchar(50) NOT NULL,
      `user_id` int NOT NULL,
      `active_user` int DEFAULT NULL,
      `account_id` int NOT NULL,
      `cart_id` int NOT NULL,
      `gross_amount` decimal(18,2) NOT NULL,
      `items_json` mediumtext NOT NULL,
      `state` varchar(16) NOT NULL,
      `started_ms` bigint NOT NULL,
      `snap_token` varchar(150) DEFAULT NULL,
      `redirect_url` varchar(1024) DEFAULT NULL,
      `sale_id` int DEFAULT NULL,
      `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
      `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
      PRIMARY KEY (`order_id`),
      UNIQUE KEY `active_user` (`active_user`),
      UNIQUE KEY `sale_id` (`sale_id`),
      KEY `user_id` (`user_id`),
      CONSTRAINT `shop_payments_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

    -- Waktu transaksi mengikuti tanggal impor. Tidak ada transaksi di masa depan.
    SET v_now   = CURRENT_TIMESTAMP;
    SET v_first = DATE_FORMAT(v_now, '%Y-%m-01');
    SET v_prev  = DATE_SUB(v_first, INTERVAL 1 MONTH);
    SET v_last  = LAST_DAY(v_first);
    SET v_span  = TIMESTAMPDIFF(SECOND, v_first, v_now);
    SET v_t1 = TIMESTAMPADD(SECOND, FLOOR(v_span * 3 / 100), v_first);
    SET v_t2 = TIMESTAMPADD(SECOND, FLOOR(v_span * 11 / 100), v_first);
    SET v_t3 = TIMESTAMPADD(SECOND, FLOOR(v_span * 22 / 100), v_first);
    SET v_t4 = TIMESTAMPADD(SECOND, FLOOR(v_span * 34 / 100), v_first);
    SET v_t5 = TIMESTAMPADD(SECOND, FLOOR(v_span * 48 / 100), v_first);
    SET v_t6 = TIMESTAMPADD(SECOND, FLOOR(v_span * 61 / 100), v_first);
    SET v_t7 = TIMESTAMPADD(SECOND, FLOOR(v_span * 79 / 100), v_first);
    SET v_t8 = TIMESTAMPADD(SECOND, FLOOR(v_span * 96 / 100), v_first);

    START TRANSACTION;

    -- 1. Katalog dan kategori bersama. Stok sudah memperhitungkan pembelian contoh.

    INSERT INTO `categories` (`category_id`, `name`, `type`) VALUES
      (1, 'Salary', 'income'),
      (2, 'Freelance', 'income'),
      (3, 'Investment', 'income'),
      (4, 'Bonus', 'income'),
      (5, 'Business', 'income'),
      (6, 'Food & Drink', 'expense'),
      (7, 'Transportation', 'expense'),
      (8, 'Shopping', 'expense'),
      (9, 'Bill', 'expense'),
      (10, 'Entertainment', 'expense'),
      (11, 'Health', 'expense'),
      (12, 'Education', 'expense'),
      (13, 'Gaji', 'income'),
      (14, 'Makanan', 'expense'),
      (15, 'Transportasi', 'expense');

    INSERT INTO `banks` (`bank_id`, `bank_name`) VALUES
      (1, 'BRI'),
      (2, 'BCA'),
      (3, 'Bank Mandiri'),
      (4, 'BNI'),
      (5, 'Bank Mega');

    INSERT INTO `products` (`product_id`, `product_name`, `unit`, `unit_price`, `min_stock`, `stock`, `bank_id`) VALUES
      ('ETOL-001', 'BRIZZI', 'kartu', 25000.00, 5, 49, 1),
      ('ETOL-002', 'Flazz', 'kartu', 25000.00, 5, 44, 2),
      ('ETOL-003', 'e-Money Mandiri', 'kartu', 25000.00, 5, 40, 3),
      ('ETOL-004', 'TapCash', 'kartu', 25000.00, 5, 34, 4),
      ('ETOL-005', 'Kartu MegaCash', 'kartu', 25000.00, 5, 30, 5);

    -- 2. Dua pengguna biasa. Nama admin tidak memberikan hak khusus.

    INSERT INTO `users` (`user_id`, `username`, `email`, `password`) VALUES
      (1, 'admin', 'admin@fintrack.test', '$2a$12$pc2MYzGKPpx1ED3OofAxeOaGEEXfJ0qFJku1Whw6VvZ5oE0FxFiPa'),
      (2, 'chika', 'chika@fintrack.test', '$2a$12$pc2MYzGKPpx1ED3OofAxeOaGEEXfJ0qFJku1Whw6VvZ5oE0FxFiPa');

    INSERT INTO `profiles` (`profile_id`, `user_id`, `full_name`, `phone_number`, `address`) VALUES
      (1, 1, 'Admin Demo', NULL, 'Kota Contoh'),
      (2, 2, 'Chika Demo', NULL, 'Kota Simulasi');

    -- 3. Setiap pengguna memiliki satu dompet tunai dan satu dompet digital.

    INSERT INTO `account_wallets` (`account_id`, `user_id`, `account_name`, `balance`) VALUES
      (1, 1, 'Tunai Admin', 2030000.00),
      (2, 1, 'GoPay Admin', 570000.00),
      (3, 2, 'Tunai Chika', 1370000.00),
      (4, 2, 'DANA Chika', 530000.00);

    INSERT INTO `physical_wallet` (`account_id`, `account_number`, `provider_name`) VALUES
      (1, NULL, 'Cash'),
      (3, NULL, 'Cash');

    INSERT INTO `ewallet` (`account_id`, `provider_name`, `account_number`) VALUES
      (2, 'GoPay', '000000000002'),
      (4, 'DANA', '000000000004');

    -- 4. Riwayat dua bulan. Saldo awal semua dompet sebelum transaksi pertama adalah nol.

    INSERT INTO `transactions` (`transaction_id`, `user_id`, `account_id`, `category_id`, `transaction_name`, `amount`, `transaction_type`, `transaction_date`, `note`) VALUES
      (1, 1, 1, 1, 'Gaji paruh waktu', 900000.00, 'income', TIMESTAMP(DATE_ADD(v_prev, INTERVAL 1 DAY), '09:00:00'), 'Pemasukan bulan lalu'),
      (2, 2, 3, 1, 'Gaji asisten praktikum', 750000.00, 'income', TIMESTAMP(DATE_ADD(v_prev, INTERVAL 1 DAY), '09:00:00'), 'Pemasukan bulan lalu'),
      (3, 1, 2, 2, 'Jasa desain pamflet', 350000.00, 'income', TIMESTAMP(DATE_ADD(v_prev, INTERVAL 5 DAY), '09:00:00'), 'Proyek lepas'),
      (4, 2, 4, 2, 'Pesanan ilustrasi', 400000.00, 'income', TIMESTAMP(DATE_ADD(v_prev, INTERVAL 5 DAY), '09:00:00'), 'Proyek lepas'),
      (5, 1, 1, 12, 'Buku pemrograman', 100000.00, 'expense', TIMESTAMP(DATE_ADD(v_prev, INTERVAL 12 DAY), '09:00:00'), 'Buku kuliah'),
      (6, 2, 3, 7, 'Transportasi kampus', 100000.00, 'expense', TIMESTAMP(DATE_ADD(v_prev, INTERVAL 12 DAY), '09:00:00'), 'Perjalanan bulan lalu'),
      (7, 1, 2, 9, 'Paket internet', 50000.00, 'expense', TIMESTAMP(DATE_ADD(v_prev, INTERVAL 21 DAY), '09:00:00'), 'Data seluler'),
      (8, 2, 4, 10, 'Langganan musik', 50000.00, 'expense', TIMESTAMP(DATE_ADD(v_prev, INTERVAL 21 DAY), '09:00:00'), 'Musik digital'),
      (9, 1, 1, 1, 'Gaji paruh waktu', 1500000.00, 'income', v_t1, 'Pemasukan bulan ini'),
      (10, 2, 3, 1, 'Gaji asisten praktikum', 1000000.00, 'income', v_t1, 'Pemasukan bulan ini'),
      (11, 1, 2, 2, 'Desain poster acara', 500000.00, 'income', v_t2, 'Proyek lepas'),
      (12, 2, 4, 2, 'Desain stiker', 300000.00, 'income', v_t2, 'Proyek lepas'),
      (13, 1, 1, 6, 'Makan siang', 60000.00, 'expense', v_t3, 'Kantin kampus'),
      (14, 2, 3, 6, 'Belanja mingguan', 90000.00, 'expense', v_t3, 'Bahan makanan'),
      (15, 1, 2, 7, 'Ojek ke kampus', 80000.00, 'expense', v_t4, 'Transportasi mingguan'),
      (16, 2, 4, 7, 'Tiket kereta', 45000.00, 'expense', v_t4, 'Perjalanan ke kampus'),
      (17, 1, 1, 12, 'Buku basis data', 150000.00, 'expense', v_t5, 'Bahan praktikum'),
      (18, 2, 3, 12, 'Modul praktikum', 100000.00, 'expense', v_t5, 'Materi kelas'),
      (19, 1, 2, 9, 'Tagihan internet', 100000.00, 'expense', v_t6, 'Internet bulanan'),
      (20, 2, 4, 10, 'Tiket bioskop', 50000.00, 'expense', v_t6, 'Hiburan'),
      (21, 1, 1, 6, 'Belanja bahan masak', 60000.00, 'expense', v_t7, 'Kebutuhan harian'),
      (22, 2, 3, 7, 'Isi bensin', 90000.00, 'expense', v_t7, 'Transportasi harian'),
      (23, 1, 2, 8, 'E-Money Shop #1', 50000.00, 'expense', v_t8, 'Midtrans FT-00000000000000000000000000000001'),
      (24, 2, 4, 8, 'E-Money Shop #2', 25000.00, 'expense', v_t8, 'Midtrans FT-00000000000000000000000000000002');

    -- 5. Anggaran bulan berjalan dan peringatan pada 80 persen anggaran.

    INSERT INTO `budgets` (`budget_id`, `user_id`, `category_id`, `category_budget`, `threshold`, `start_date`, `end_date`) VALUES
      (1, 1, 6, 140000.00, 80.00, v_first, v_last),
      (2, 1, 7, 200000.00, 80.00, v_first, v_last),
      (3, 1, 8, 200000.00, 80.00, v_first, v_last),
      (4, 1, 12, 300000.00, 80.00, v_first, v_last),
      (5, 2, 7, 150000.00, 80.00, v_first, v_last),
      (6, 2, 6, 300000.00, 80.00, v_first, v_last),
      (7, 2, 8, 150000.00, 80.00, v_first, v_last),
      (8, 2, 10, 100000.00, 80.00, v_first, v_last);

    INSERT INTO `notifications` (`notification_id`, `user_id`, `budget_id`, `message`, `notification_date`, `is_read`) VALUES
      (1, 1, 1, 'Food & Drink threshold reached', v_t7, 0),
      (2, 2, 5, 'Transportation threshold reached', v_t7, 0);

    -- 6. Riwayat Shop bersifat simulasi. Tidak ada permintaan ke Midtrans ataupun token aktif.

    INSERT INTO `carts` (`cart_id`, `user_id`, `created_at`) VALUES
      (1, 1, v_t2),
      (2, 2, v_t2);

    INSERT INTO `favorites` (`user_id`, `product_id`, `added_at`) VALUES
      (1, 'ETOL-002', v_t3),
      (1, 'ETOL-003', v_t4),
      (2, 'ETOL-001', v_t3),
      (2, 'ETOL-004', v_t4);

    INSERT INTO `sales` (`sale_id`, `sale_date`, `total`, `user_id`) VALUES
      (1, v_t8, 50000.00, 1),
      (2, v_t8, 25000.00, 2);

    INSERT INTO `sale_details` (`sale_id`, `product_id`, `quantity`, `sale_price`) VALUES
      (1, 'ETOL-001', 1, 25000.00),
      (1, 'ETOL-004', 1, 25000.00),
      (2, 'ETOL-002', 1, 25000.00);

    INSERT INTO `shop_payments` (`order_id`, `user_id`, `active_user`, `account_id`, `cart_id`, `gross_amount`, `items_json`, `state`, `started_ms`, `snap_token`, `redirect_url`, `sale_id`, `created_at`, `updated_at`) VALUES
      ('FT-00000000000000000000000000000001', 1, NULL, 2, 1, 50000.00, '[{"productId":"ETOL-001","name":"BRIZZI","quantity":1,"price":25000},{"productId":"ETOL-004","name":"TapCash","quantity":1,"price":25000}]', 'PAID', UNIX_TIMESTAMP(v_t8) * 1000, NULL, NULL, 1, v_t8, v_t8),
      ('FT-00000000000000000000000000000002', 2, NULL, 4, 2, 25000.00, '[{"productId":"ETOL-002","name":"Flazz","quantity":1,"price":25000}]', 'PAID', UNIX_TIMESTAMP(v_t8) * 1000, NULL, NULL, 2, v_t8, v_t8);

    -- Isi keranjang saat ini terpisah dari detail pembelian yang sudah selesai.

    INSERT INTO `cart_details` (`cart_id`, `product_id`, `quantity`) VALUES
      (1, 'ETOL-003', 1),
      (2, 'ETOL-004', 1);

    -- 7. Rekap tiap dompet dan analisis pengeluaran untuk kedua bulan.

    INSERT INTO `reports` (`report_id`, `user_id`, `account_id`, `report_type`, `start_date`, `end_date`, `total_income`, `total_expense`, `ending_balance`, `generated_at`) VALUES
      (1, 1, 1, 'monthly', v_prev, LAST_DAY(v_prev), 900000.00, 100000.00, 800000.00, TIMESTAMP(LAST_DAY(v_prev), '23:59:59')),
      (2, 1, 2, 'monthly', v_prev, LAST_DAY(v_prev), 350000.00, 50000.00, 300000.00, TIMESTAMP(LAST_DAY(v_prev), '23:59:59')),
      (3, 2, 3, 'monthly', v_prev, LAST_DAY(v_prev), 750000.00, 100000.00, 650000.00, TIMESTAMP(LAST_DAY(v_prev), '23:59:59')),
      (4, 2, 4, 'monthly', v_prev, LAST_DAY(v_prev), 400000.00, 50000.00, 350000.00, TIMESTAMP(LAST_DAY(v_prev), '23:59:59')),
      (5, 1, 1, 'monthly', v_first, v_last, 1500000.00, 270000.00, 2030000.00, v_now),
      (6, 1, 2, 'monthly', v_first, v_last, 500000.00, 230000.00, 570000.00, v_now),
      (7, 2, 3, 'monthly', v_first, v_last, 1000000.00, 280000.00, 1370000.00, v_now),
      (8, 2, 4, 'monthly', v_first, v_last, 300000.00, 120000.00, 530000.00, v_now);

    INSERT INTO `analysis` (`analysis_id`, `user_id`, `start_date`, `end_date`, `total_expense`, `largest_category_id`, `average_expense`, `generated_at`) VALUES
      (1, 1, v_prev, LAST_DAY(v_prev), 150000.00, 12, 75000.00, TIMESTAMP(LAST_DAY(v_prev), '23:59:59')),
      (2, 2, v_prev, LAST_DAY(v_prev), 150000.00, 7, 75000.00, TIMESTAMP(LAST_DAY(v_prev), '23:59:59')),
      (3, 1, v_first, v_last, 500000.00, 12, 83333.33, v_now),
      (4, 2, v_first, v_last, 400000.00, 7, 66666.67, v_now);

    INSERT INTO `analysis_category_percentage` (`id`, `analysis_id`, `category_id`, `percentage`, `total_amount`) VALUES
      (1, 1, 9, 33.33, 50000.00),
      (2, 1, 12, 66.67, 100000.00),
      (3, 2, 7, 66.67, 100000.00),
      (4, 2, 10, 33.33, 50000.00),
      (5, 3, 6, 24.00, 120000.00),
      (6, 3, 7, 16.00, 80000.00),
      (7, 3, 8, 10.00, 50000.00),
      (8, 3, 9, 20.00, 100000.00),
      (9, 3, 12, 30.00, 150000.00),
      (10, 4, 6, 22.50, 90000.00),
      (11, 4, 7, 33.75, 135000.00),
      (12, 4, 8, 6.25, 25000.00),
      (13, 4, 10, 12.50, 50000.00),
      (14, 4, 12, 25.00, 100000.00);

    -- Pastikan saldo untuk setiap dompet sesuai dengan riwayatnya sebelum disimpan.
    IF EXISTS (
      SELECT 1
      FROM account_wallets AS w
      WHERE w.balance <> (
        SELECT COALESCE(SUM(CASE WHEN t.transaction_type = 'income'
                                 THEN t.amount ELSE -t.amount END), 0)
        FROM transactions AS t
        WHERE t.account_id = w.account_id AND t.user_id = w.user_id
      )
    ) THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Saldo dompet tidak sesuai dengan riwayat demo.';
    END IF;
    COMMIT;

    SELECT u.username,
           (SELECT COUNT(*) FROM account_wallets AS w WHERE w.user_id = u.user_id) AS dompet,
           (SELECT COUNT(*) FROM transactions AS t WHERE t.user_id = u.user_id) AS transaksi,
           (SELECT SUM(w.balance) FROM account_wallets AS w WHERE w.user_id = u.user_id) AS saldo,
           (SELECT COUNT(*) FROM sales AS s WHERE s.user_id = u.user_id) AS pembelian
    FROM users AS u ORDER BY u.user_id;
  END IF;
END$$
DELIMITER ;

CALL `_ft_install_local_demo_2u_b7106e`();
DROP PROCEDURE `_ft_install_local_demo_2u_b7106e`;

INSERT INTO products (product_id, product_name, unit, unit_price, min_stock, stock, bank_id)
VALUES
	('ETOL-006', 'e-Money Mandiri Tahilalats', 'kartu', 30000, 5, 10, 3);
	('ETOL-007', 'e-Money Mandiri Spiderman', 'kartu', 30000, 2, 5, 3),
	('ETOL-008', 'e-Money Mandiri Barbie', 'kartu', 30000, 5, 15, 3),
	('ETOL-0011', 'BRIZZI Pulau Padar', 'kartu', 30000, 5, 25, 1),
	('ETOL-009', 'BCA Flazz The Powerpuff Girls', 'kartu', 30000, 2, 15, 2),
	('ETOL-010', 'BCA Flazz Satoru Gojo', 'kartu', 30000, 5, 20, 2);
