-- Tabel dan data acuan yang dibuat otomatis saat aplikasi mulai. Aman dijalankan berulang.
-- Sumber: database/fintrack_db.sql (tanpa akun dan data demo).

CREATE TABLE IF NOT EXISTS `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(100) DEFAULT NULL,
  `email` varchar(30) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `Unique_users_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `profiles` (
  `profile_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `full_name` varchar(50) DEFAULT NULL,
  `phone_number` varchar(30) DEFAULT NULL,
  `address` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`profile_id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `profiles_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `categories` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `type` enum('income','expense') NOT NULL,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `Unique_category_name_type` (`name`,`type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `account_wallets` (
  `account_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `account_name` varchar(100) NOT NULL,
  `balance` decimal(18,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`account_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `account_wallets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `physical_wallet` (
  `account_id` int NOT NULL,
  `account_number` varchar(20) DEFAULT NULL,
  `provider_name` varchar(50) NOT NULL DEFAULT 'Cash',
  PRIMARY KEY (`account_id`),
  CONSTRAINT `physical_wallet_ibfk_1` FOREIGN KEY (`account_id`) REFERENCES `account_wallets` (`account_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `ewallet` (
  `account_id` int NOT NULL,
  `provider_name` varchar(50) NOT NULL,
  `account_number` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`account_id`),
  UNIQUE KEY `Unique_wallet` (`account_id`,`provider_name`,`account_number`),
  CONSTRAINT `ewallet_ibfk_1` FOREIGN KEY (`account_id`) REFERENCES `account_wallets` (`account_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `transactions` (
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

CREATE TABLE IF NOT EXISTS `budgets` (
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

CREATE TABLE IF NOT EXISTS `notifications` (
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

CREATE TABLE IF NOT EXISTS `reports` (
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

CREATE TABLE IF NOT EXISTS `analysis` (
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

CREATE TABLE IF NOT EXISTS `analysis_category_percentage` (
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

CREATE TABLE IF NOT EXISTS `banks` (
  `bank_id` int NOT NULL AUTO_INCREMENT,
  `bank_name` varchar(50) NOT NULL,
  PRIMARY KEY (`bank_id`),
  UNIQUE KEY `bank_name` (`bank_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `products` (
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

CREATE TABLE IF NOT EXISTS `favorites` (
  `user_id` int NOT NULL,
  `product_id` varchar(20) NOT NULL,
  `added_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`,`product_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `favorites_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  CONSTRAINT `favorites_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `carts` (
  `cart_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`cart_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `carts_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `cart_details` (
  `cart_id` int NOT NULL,
  `product_id` varchar(20) NOT NULL,
  `quantity` int NOT NULL,
  PRIMARY KEY (`cart_id`,`product_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `cart_details_ibfk_1` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`cart_id`) ON DELETE CASCADE,
  CONSTRAINT `cart_details_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `sales` (
  `sale_id` int NOT NULL AUTO_INCREMENT,
  `sale_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `total` decimal(18,2) NOT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`sale_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `sales_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `sale_details` (
  `sale_id` int NOT NULL,
  `product_id` varchar(20) NOT NULL,
  `quantity` int NOT NULL,
  `sale_price` decimal(18,2) NOT NULL,
  PRIMARY KEY (`sale_id`,`product_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `sale_details_ibfk_1` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`sale_id`) ON DELETE CASCADE,
  CONSTRAINT `sale_details_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `shop_payments` (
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

INSERT IGNORE INTO `categories` (`category_id`, `name`, `type`) VALUES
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

INSERT IGNORE INTO `banks` (`bank_id`, `bank_name`) VALUES
  (1, 'BRI'),
  (2, 'BCA'),
  (3, 'Bank Mandiri'),
  (4, 'BNI'),
  (5, 'Bank Mega');

INSERT IGNORE INTO `products` (`product_id`, `product_name`, `unit`, `unit_price`, `min_stock`, `stock`, `bank_id`) VALUES
  ('ETOL-001', 'BRIZZI', 'kartu', 25000.00, 5, 49, 1),
  ('ETOL-002', 'Flazz', 'kartu', 25000.00, 5, 44, 2),
  ('ETOL-003', 'e-Money Mandiri', 'kartu', 25000.00, 5, 40, 3),
  ('ETOL-004', 'TapCash', 'kartu', 25000.00, 5, 34, 4),
  ('ETOL-005', 'Kartu MegaCash', 'kartu', 25000.00, 5, 30, 5);

INSERT IGNORE INTO `products` (`product_id`, `product_name`, `unit`, `unit_price`, `min_stock`, `stock`, `bank_id`) VALUES
  ('ETOL-006', 'e-Money Mandiri Tahilalats', 'kartu', 30000, 5, 10, 3),
  ('ETOL-007', 'e-Money Mandiri Spiderman', 'kartu', 30000, 2, 5, 3),
  ('ETOL-008', 'e-Money Mandiri Barbie', 'kartu', 30000, 5, 15, 3),
  ('ETOL-0011', 'BRIZZI Pulau Padar', 'kartu', 30000, 5, 25, 1),
  ('ETOL-009', 'BCA Flazz The Powerpuff Girls', 'kartu', 30000, 2, 15, 2),
  ('ETOL-010', 'BCA Flazz Satoru Gojo', 'kartu', 30000, 5, 20, 2);
