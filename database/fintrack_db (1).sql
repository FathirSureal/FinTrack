-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 20, 2026 at 09:54 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `fintrack_db`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `generate_profiles` ()   BEGIN
    DECLARE done      INT DEFAULT 0;
    DECLARE uid       INT;
    DECLARE fn        VARCHAR(50);
    DECLARE mn        VARCHAR(50);
    DECLARE ln        VARCHAR(50);
    DECLARE sn        VARCHAR(50);
    DECLARE full_nm   VARCHAR(150);
    DECLARE phone     VARCHAR(20);
    DECLARE addr      VARCHAR(200);

    DECLARE first_names VARCHAR(500) DEFAULT 'Putri,Jingga,Carissa,Andi,Kevin,Aila,Salsa,Nevy,Julio,Misael,Tasya,Raka,Anisa,Fahmi,Aulia,Nayya';
    DECLARE mid_names   VARCHAR(300) DEFAULT 'Nur,Dwi,Tri,Ayu,Rizky,Maharani,Indah,Putra,Sakti';
    DECLARE last_names  VARCHAR(300) DEFAULT 'Wijaya,Saputra,Mahendra,Permata,Pratama,Santoso,Nugraha,Ramadhan,Lestari,Aulia';
    DECLARE streets     VARCHAR(200) DEFAULT 'Ketintang,Melati,Anggrek,Sudirman,Kenanga,Mangga';

    DECLARE cur CURSOR FOR SELECT user_id FROM users;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN cur;
    read_loop: LOOP
        FETCH cur INTO uid;
        IF done THEN LEAVE read_loop; END IF;

        -- Pick random element dari setiap list
        SET fn = TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(first_names, ',', FLOOR(1 + RAND() * 15)), ',', -1));
        SET mn = TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(mid_names,   ',', FLOOR(1 + RAND() * 9)),  ',', -1));
        SET ln = TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(last_names,  ',', FLOOR(1 + RAND() * 10)), ',', -1));
        SET sn = TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(streets,     ',', FLOOR(1 + RAND() * 6)),  ',', -1));

        -- 2 atau 3 kata (random)
        IF FLOOR(RAND() * 3) = 0
            THEN SET full_nm = CONCAT(fn, ' ', mn, ' ', ln);
            ELSE SET full_nm = CONCAT(fn, ' ', ln);
        END IF;

        SET phone = CONCAT('08', LPAD(FLOOR(RAND() * 10000000000), 10, '0'));
        SET addr  = CONCAT('Jl. ', sn, ' No ', FLOOR(1 + RAND() * 300));

        INSERT INTO profiles (user_id, full_name, phone_number, address)
        VALUES (uid, full_nm, phone, addr);

    END LOOP;
    CLOSE cur;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `generate_users` ()   BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 50 DO
        INSERT INTO users (username, email, password)
        VALUES (CONCAT('user', i), CONCAT('user', i, '@mail.com'), CONCAT('fintrack', 100 + i));
        SET i = i + 1;
    END WHILE;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `account_wallets`
--

CREATE TABLE `account_wallets` (
  `account_id` int(16) NOT NULL,
  `user_id` int(16) NOT NULL,
  `account_name` varchar(100) NOT NULL,
  `balance` decimal(18,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `account_wallets`
--

INSERT INTO `account_wallets` (`account_id`, `user_id`, `account_name`, `balance`) VALUES
(1, 1, 'Dompet Cash', 908788286724.00),
(3, 2, 'Dompet Utama', 2946010.00),
(4, 3, 'OVO Tasya', 1800000.00),
(11, 1, 'apa kek', 330616.00),
(12, 1, 'a', 1220192.00),
(19, 1, 'a', 1288321.00),
(20, 1, 'a', 671222.00),
(23, 1, 'aaa', 1231.00),
(24, 1, 'a', 1231312.00),
(25, 1, 'aasda', -7888.00),
(29, 101, 'Tunai', 725000.00),
(30, 101, 'GoPay', 20000.00),
(31, 102, 'Tunai', 750000.00),
(32, 102, 'GoPay', 58000.00),
(33, 103, 'Tunai', 750000.00),
(34, 103, 'GoPay', 70000.00),
(35, 104, 'Tunai', 750000.00),
(36, 104, 'GoPay', 70000.00),
(38, 101, 'OVO', 3025000.00),
(41, 101, 'invalid type', 100000.00);

-- --------------------------------------------------------

--
-- Table structure for table `analysis`
--

CREATE TABLE `analysis` (
  `analysis_id` int(16) NOT NULL,
  `user_id` int(16) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `total_expense` decimal(18,2) NOT NULL DEFAULT 0.00,
  `largest_category_id` int(16) DEFAULT NULL,
  `average_expense` decimal(18,2) NOT NULL DEFAULT 0.00,
  `generated_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `analysis`
--

INSERT INTO `analysis` (`analysis_id`, `user_id`, `start_date`, `end_date`, `total_expense`, `largest_category_id`, `average_expense`, `generated_at`) VALUES
(1, 1, '2026-06-01', '2026-06-30', 713000.00, 8, 118833.33, '2026-06-05 14:45:59'),
(2, 2, '2026-06-01', '2026-06-30', 50000.00, 6, 50000.00, '2026-06-05 14:45:59'),
(3, 3, '2026-06-01', '2026-06-30', 300000.00, 8, 300000.00, '2026-06-05 14:45:59');

-- --------------------------------------------------------

--
-- Table structure for table `analysis_category_percentage`
--

CREATE TABLE `analysis_category_percentage` (
  `id` int(16) NOT NULL,
  `analysis_id` int(16) NOT NULL,
  `category_id` int(16) NOT NULL,
  `percentage` decimal(5,2) NOT NULL DEFAULT 0.00,
  `total_amount` decimal(18,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `analysis_category_percentage`
--

INSERT INTO `analysis_category_percentage` (`id`, `analysis_id`, `category_id`, `percentage`, `total_amount`) VALUES
(1, 1, 6, 4.91, 35000.00),
(2, 1, 7, 2.52, 18000.00),
(3, 1, 8, 35.06, 250000.00),
(4, 1, 9, 21.04, 150000.00),
(5, 1, 10, 8.42, 60000.00),
(6, 1, 12, 28.05, 200000.00),
(7, 2, 6, 100.00, 50000.00),
(8, 3, 8, 100.00, 300000.00);

-- --------------------------------------------------------

--
-- Table structure for table `banks`
--

CREATE TABLE `banks` (
  `bank_id` int(11) NOT NULL,
  `bank_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `banks`
--

INSERT INTO `banks` (`bank_id`, `bank_name`) VALUES
(3, 'Bank Mandiri'),
(5, 'Bank Mega'),
(2, 'BCA'),
(4, 'BNI'),
(1, 'BRI');

-- --------------------------------------------------------

--
-- Table structure for table `budgets`
--

CREATE TABLE `budgets` (
  `budget_id` int(16) NOT NULL,
  `user_id` int(16) NOT NULL,
  `category_id` int(16) DEFAULT NULL,
  `category_budget` decimal(18,2) DEFAULT NULL,
  `threshold` decimal(5,2) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `budgets`
--

INSERT INTO `budgets` (`budget_id`, `user_id`, `category_id`, `category_budget`, `threshold`, `start_date`, `end_date`) VALUES
(1, 1, 6, 700000.00, 80.00, '2026-06-01', '2026-06-30'),
(3, 3, 8, 900000.00, 75.00, '2026-06-01', '2026-06-30'),
(4, 1, 12, 12000.00, 83.00, '2026-06-01', '2026-06-30'),
(5, 1, 9, 1000000.00, 100.00, '2026-06-01', '2026-06-30'),
(8, 1, 8, 1000000.00, 78.00, '2026-06-01', '2026-06-30'),
(10, 1, 1, 100000.00, 100.00, '2026-06-01', '2026-06-30'),
(13, 1, 4, 30000.00, 80.00, '2026-06-01', '2026-06-30'),
(16, 2, 2, 1000000.00, 80.00, '2026-06-01', '2026-06-30'),
(21, 2, 1, 12000.00, 83.00, '2026-06-01', '2026-06-30'),
(22, 101, 14, 300000.00, 80.00, '2026-10-01', '2026-10-31'),
(23, 102, 14, 300000.00, 80.00, '2026-10-01', '2026-10-31'),
(24, 103, 14, 300000.00, 80.00, '2026-10-01', '2026-10-31'),
(25, 104, 14, 300000.00, 80.00, '2026-10-01', '2026-10-31'),
(26, 101, 9, 0.00, 0.00, '2026-11-01', '2026-11-30'),
(27, 101, 13, 5000.00, -10.00, '2026-11-01', '2026-11-30'),
(31, 101, 12, 1204800.00, 80.00, '2026-12-01', '2026-12-31'),
(32, 101, 8, 301200.00, 80.00, '2026-12-01', '2026-12-31');

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `cart_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `carts`
--

INSERT INTO `carts` (`cart_id`, `user_id`, `created_at`) VALUES
(1, 101, '2026-12-21 02:08:05');

-- --------------------------------------------------------

--
-- Table structure for table `cart_details`
--

CREATE TABLE `cart_details` (
  `cart_id` int(11) NOT NULL,
  `product_id` varchar(20) NOT NULL,
  `quantity` int(11) NOT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int(16) NOT NULL,
  `name` varchar(50) NOT NULL,
  `type` enum('income','expense') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `name`, `type`) VALUES
(9, 'Bill', 'expense'),
(4, 'Bonus', 'income'),
(5, 'Business', 'income'),
(12, 'Education', 'expense'),
(10, 'Entertainment', 'expense'),
(6, 'Food & Drink', 'expense'),
(2, 'Freelance', 'income'),
(13, 'Gaji', 'income'),
(11, 'Health', 'expense'),
(3, 'Investment', 'income'),
(14, 'Makanan', 'expense'),
(1, 'Salary', 'income'),
(8, 'Shopping', 'expense'),
(15, 'Transportasi', 'expense'),
(7, 'Transportation', 'expense');

-- --------------------------------------------------------

--
-- Table structure for table `ewallet`
--

CREATE TABLE `ewallet` (
  `account_id` int(16) NOT NULL,
  `provider_name` varchar(50) NOT NULL,
  `account_number` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ewallet`
--

INSERT INTO `ewallet` (`account_id`, `provider_name`, `account_number`) VALUES
(4, 'OVO', '082345678901'),
(20, 'OVO', '09121312313'),
(23, 'OVO', ''),
(24, 'GoPay', '09121312313'),
(25, 're', '09121312313'),
(30, 'GoPay', NULL),
(32, 'GoPay', NULL),
(34, 'GoPay', NULL),
(36, 'GoPay', NULL),
(38, '', '09121312313');

-- --------------------------------------------------------

--
-- Table structure for table `favorites`
--

CREATE TABLE `favorites` (
  `user_id` int(11) NOT NULL,
  `product_id` varchar(20) NOT NULL,
  `added_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `favorites`
--

INSERT INTO `favorites` (`user_id`, `product_id`, `added_at`) VALUES
(101, 'ETOL-004', '2026-12-21 02:36:51');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `notification_id` int(16) NOT NULL,
  `user_id` int(16) NOT NULL,
  `budget_id` int(16) NOT NULL,
  `message` varchar(50) NOT NULL,
  `notification_date` datetime NOT NULL DEFAULT current_timestamp(),
  `is_read` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`notification_id`, `user_id`, `budget_id`, `message`, `notification_date`, `is_read`) VALUES
(3, 3, 3, 'Shopping mendekati threshold', '2026-06-05 14:45:59', 0),
(10, 1, 8, 'Shopping threshold reached', '2026-06-16 16:50:09', 1),
(12, 1, 8, 'Shopping threshold reached', '2026-06-18 20:43:06', 1),
(14, 1, 10, 'Salary threshold reached', '2026-06-19 11:11:11', 1),
(18, 2, 21, 'Salary threshold reached', '2026-06-19 14:54:28', 0),
(19, 101, 22, 'Pantau anggaran makanan bulan ini', '2026-10-19 18:11:52', 1),
(20, 102, 23, 'Pantau anggaran makanan bulan ini', '2026-10-19 18:11:52', 0),
(21, 103, 24, 'Pantau anggaran makanan bulan ini', '2026-10-19 18:11:52', 0),
(22, 104, 25, 'Pantau anggaran makanan bulan ini', '2026-10-19 18:11:52', 0);

-- --------------------------------------------------------

--
-- Table structure for table `physical_wallet`
--

CREATE TABLE `physical_wallet` (
  `account_id` int(16) NOT NULL,
  `account_number` varchar(20) DEFAULT NULL,
  `provider_name` varchar(50) NOT NULL DEFAULT 'Cash'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `physical_wallet`
--

INSERT INTO `physical_wallet` (`account_id`, `account_number`, `provider_name`) VALUES
(1, NULL, 'Cash'),
(3, '', 'Cash'),
(11, NULL, 'Cash'),
(12, NULL, 'Cash'),
(19, NULL, 'Cash'),
(29, NULL, 'Cash'),
(31, NULL, 'Cash'),
(33, NULL, 'Cash'),
(35, NULL, 'Cash'),
(41, '09121312313', 'Cash');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` varchar(20) NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `unit` varchar(20) NOT NULL,
  `unit_price` decimal(18,2) NOT NULL,
  `min_stock` int(11) NOT NULL,
  `stock` int(11) NOT NULL,
  `bank_id` int(11) NOT NULL
) ;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `product_name`, `unit`, `unit_price`, `min_stock`, `stock`, `bank_id`) VALUES
('ETOL-001', 'BRIZZI', 'kartu', 25000.00, 5, 41, 1),
('ETOL-002', 'Flazz', 'kartu', 25000.00, 5, 45, 2),
('ETOL-003', 'e-Money Mandiri', 'kartu', 25000.00, 5, 37, 3),
('ETOL-004', 'TapCash', 'kartu', 25000.00, 5, 26, 4),
('ETOL-005', 'Kartu MegaCash', 'kartu', 25000.00, 5, 28, 5);

-- --------------------------------------------------------

--
-- Table structure for table `profiles`
--

CREATE TABLE `profiles` (
  `profile_id` int(16) NOT NULL,
  `user_id` int(16) NOT NULL,
  `full_name` varchar(50) DEFAULT NULL,
  `phone_number` varchar(30) DEFAULT NULL,
  `address` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `profiles`
--

INSERT INTO `profiles` (`profile_id`, `user_id`, `full_name`, `phone_number`, `address`) VALUES
(1, 10, 'Kevin Saputra', '086347021419', 'Jl. Anggrek No 153'),
(2, 11, 'Misael Pratama', '088519458983', 'Jl. Ketintang No 81'),
(3, 12, 'Raka Pratama', '082899420673', 'Jl. Sudirman No 290'),
(4, 13, 'Aulia Putra Pratama', '086632422177', 'Jl. Kenanga No 254'),
(5, 14, 'Andi Indah Nugraha', '087262267998', 'Jl. Melati No 131'),
(6, 15, 'Aulia Pratama', '081128120237', 'Jl. Melati No 295'),
(7, 16, 'Julio Lestari', '080750681656', 'Jl. Sudirman No 77'),
(8, 17, 'Putri Rizky Pratama', '080171382734', 'Jl. Sudirman No 48'),
(9, 18, 'Raka Wijaya', '087872508603', 'Jl. Anggrek No 179'),
(10, 19, 'Misael Santoso', '084041109703', 'Jl. Mangga No 83'),
(11, 1, 'tasya sasya', '085331857106', 'Jl. Sudirman No 194aa'),
(12, 20, 'Misael Aulia', '088459103245', 'Jl. Melati No 277'),
(13, 21, 'Jingga Lestari', '085050350721', 'Jl. Melati No 286'),
(14, 22, 'Andi Aulia', '089775359015', 'Jl. Sudirman No 233'),
(15, 23, 'Aulia Aulia', '081068616212', 'Jl. Kenanga No 276'),
(16, 24, 'Andi Maharani Wijaya', '089863231871', 'Jl. Anggrek No 25'),
(17, 25, 'Salsa Santoso', '088490304572', 'Jl. Mangga No 139'),
(18, 26, 'Raka Ayu Nugraha', '086885981957', 'Jl. Melati No 71'),
(19, 27, 'Jingga Lestari', '083448962972', 'Jl. Sudirman No 150'),
(20, 28, 'Salsa Pratama', '084299154220', 'Jl. Ketintang No 110'),
(21, 29, 'Julio Pratama', '085531686372', 'Jl. Anggrek No 140'),
(22, 2, 'Tasya Sakti Ramadhana', '080453843651', 'Jl. Mangga No 249'),
(23, 30, 'Aulia Santoso', '084410533816', 'Jl. Melati No 289'),
(24, 31, 'Nevy Rizky Saputra', '087077498973', 'Jl. Ketintang No 268'),
(25, 32, 'Aila Nur Saputra', '085279732984', 'Jl. Sudirman No 299'),
(26, 33, 'Aila Ramadhan', '084626613133', 'Jl. Kenanga No 204'),
(27, 34, 'Putri Sakti Aulia', '082903284815', 'Jl. Sudirman No 247'),
(28, 35, 'Andi Lestari', '085796671915', 'Jl. Melati No 53'),
(29, 36, 'Carissa Permata', '088650484586', 'Jl. Melati No 185'),
(30, 37, 'Nevy Maharani Permata', '084167880876', 'Jl. Ketintang No 239'),
(31, 38, 'Tasya Aulia', '085385251338', 'Jl. Ketintang No 8'),
(32, 39, 'Nevy Nugraha', '089140053334', 'Jl. Ketintang No 74'),
(33, 3, 'Nevy Indah Wijaya', '081619347149', 'Jl. Melati No 56'),
(34, 40, 'Salsa Maharani Aulia', '086984983800', 'Jl. Kenanga No 148'),
(35, 41, 'Aila Santoso', '083478187651', 'Jl. Kenanga No 205'),
(36, 42, 'Aila Indah Ramadhan', '085761979721', 'Jl. Sudirman No 71'),
(37, 43, 'Salsa Mahendra', '084067613979', 'Jl. Kenanga No 77'),
(38, 44, 'Putri Rizky Santoso', '084757789163', 'Jl. Mangga No 167'),
(39, 45, 'Aila Permata', '085569058177', 'Jl. Kenanga No 236'),
(40, 46, 'Andi Ramadhan', '087856357654', 'Jl. Ketintang No 292'),
(41, 47, 'Nevy Santoso', '088323238993', 'Jl. Mangga No 126'),
(42, 48, 'Julio Ramadhan', '084194242967', 'Jl. Sudirman No 160'),
(43, 49, 'Salsa Ayu Lestari', '080888267747', 'Jl. Mangga No 273'),
(44, 4, 'Kevin Indah Santoso', '081349181953', 'Jl. Kenanga No 133'),
(45, 50, 'Anisa Indah Saputra', '086779389071', 'Jl. Anggrek No 98'),
(46, 5, 'Julio Saputra', '080565373339', 'Jl. Mangga No 42'),
(47, 6, 'Nevy Permata', '081002850123', 'Jl. Anggrek No 179'),
(48, 7, 'Tasya Wijaya', '086358853537', 'Jl. Anggrek No 275'),
(49, 8, 'Tasya Wijaya', '085270351874', 'Jl. Melati No 46'),
(50, 9, 'Carissa Santoso', '080152975907', 'Jl. Melati No 40'),
(52, 101, 'Chika', NULL, NULL),
(53, 102, 'Andi Pratama', NULL, NULL),
(54, 103, 'Sinta Maharani', NULL, NULL),
(55, 104, 'Budi Santoso', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

CREATE TABLE `reports` (
  `report_id` int(16) NOT NULL,
  `user_id` int(16) NOT NULL,
  `account_id` int(16) NOT NULL,
  `report_type` enum('daily','weekly','monthly') NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `total_income` decimal(18,2) NOT NULL DEFAULT 0.00,
  `total_expense` decimal(18,2) NOT NULL DEFAULT 0.00,
  `ending_balance` decimal(18,2) NOT NULL DEFAULT 0.00,
  `generated_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reports`
--

INSERT INTO `reports` (`report_id`, `user_id`, `account_id`, `report_type`, `start_date`, `end_date`, `total_income`, `total_expense`, `ending_balance`, `generated_at`) VALUES
(1, 1, 1, 'monthly', '2026-06-01', '2026-06-30', 4250000.00, 713000.00, 2500000.00, '2026-06-05 14:45:59'),
(3, 2, 3, 'monthly', '2026-06-01', '2026-06-30', 4000000.00, 50000.00, 3000000.00, '2026-06-05 14:45:59');

-- --------------------------------------------------------

--
-- Table structure for table `sales`
--

CREATE TABLE `sales` (
  `sale_id` int(11) NOT NULL,
  `sale_date` datetime NOT NULL DEFAULT current_timestamp(),
  `total` decimal(18,2) NOT NULL,
  `user_id` int(11) NOT NULL
) ;

--
-- Dumping data for table `sales`
--

INSERT INTO `sales` (`sale_id`, `sale_date`, `total`, `user_id`) VALUES
(1, '2026-12-21 02:08:11', 25000.00, 101),
(2, '2026-12-21 02:08:52', 75000.00, 101),
(3, '2026-12-21 02:35:39', 25000.00, 101),
(4, '2026-12-21 02:36:02', 225000.00, 101),
(5, '2026-12-21 02:37:10', 75000.00, 101),
(6, '2026-12-21 02:55:32', 50000.00, 101),
(7, '2026-12-21 02:56:44', 25000.00, 101),
(8, '2026-12-21 03:41:21', 25000.00, 101),
(9, '2026-12-21 03:43:54', 25000.00, 101),
(10, '2026-12-21 03:45:29', 25000.00, 101);

-- --------------------------------------------------------

--
-- Table structure for table `sale_details`
--

CREATE TABLE `sale_details` (
  `sale_id` int(11) NOT NULL,
  `product_id` varchar(20) NOT NULL,
  `quantity` int(11) NOT NULL,
  `sale_price` decimal(18,2) NOT NULL
) ;

--
-- Dumping data for table `sale_details`
--

INSERT INTO `sale_details` (`sale_id`, `product_id`, `quantity`, `sale_price`) VALUES
(1, 'ETOL-003', 1, 25000.00),
(2, 'ETOL-003', 1, 25000.00),
(2, 'ETOL-004', 2, 25000.00),
(3, 'ETOL-004', 1, 25000.00),
(4, 'ETOL-001', 9, 25000.00),
(5, 'ETOL-004', 3, 25000.00),
(6, 'ETOL-005', 2, 25000.00),
(7, 'ETOL-004', 1, 25000.00),
(8, 'ETOL-004', 1, 25000.00),
(9, 'ETOL-003', 1, 25000.00),
(10, 'ETOL-004', 1, 25000.00);

-- --------------------------------------------------------

--
-- Table structure for table `shop_payments`
--

CREATE TABLE `shop_payments` (
  `order_id` varchar(50) NOT NULL,
  `user_id` int(11) NOT NULL,
  `active_user` int(11) DEFAULT NULL,
  `account_id` int(11) NOT NULL,
  `cart_id` int(11) NOT NULL,
  `gross_amount` decimal(18,2) NOT NULL,
  `items_json` mediumtext NOT NULL,
  `state` varchar(16) NOT NULL,
  `started_ms` bigint(20) NOT NULL,
  `snap_token` varchar(150) DEFAULT NULL,
  `redirect_url` varchar(1024) DEFAULT NULL,
  `sale_id` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Dumping data for table `shop_payments`
--

INSERT INTO `shop_payments` (`order_id`, `user_id`, `active_user`, `account_id`, `cart_id`, `gross_amount`, `items_json`, `state`, `started_ms`, `snap_token`, `redirect_url`, `sale_id`, `created_at`, `updated_at`) VALUES
('FT-09e793a206ae482b81b3c84678a34cdb', 101, NULL, 29, 1, 25000.00, '[{\"productId\":\"ETOL-004\",\"name\":\"TapCash\",\"quantity\":1,\"price\":25000.00}]', 'CLOSED', 1797797973600, NULL, NULL, NULL, '2026-12-21 03:19:33', '2026-12-21 03:19:33'),
('FT-11dacc6979214cfd9024c26453052560', 101, NULL, 29, 1, 25000.00, '[{\"productId\":\"ETOL-004\",\"name\":\"TapCash\",\"quantity\":1,\"price\":25000.00}]', 'CLOSED', 1797798797550, NULL, NULL, NULL, '2026-12-21 03:33:17', '2026-12-21 03:33:17'),
('FT-5e1e36e6d4c740d78dc530ab17d0c2fe', 101, NULL, 38, 1, 25000.00, '[{\"productId\":\"ETOL-004\",\"name\":\"TapCash\",\"quantity\":1,\"price\":25000.00}]', 'CLOSED', 1797798047749, NULL, NULL, NULL, '2026-12-21 03:20:47', '2026-12-21 03:20:47'),
('FT-6cf6d989d01a4b20a54ef706f5feeb34', 101, NULL, 29, 1, 25000.00, '[{\"productId\":\"ETOL-004\",\"name\":\"TapCash\",\"quantity\":1,\"price\":25000.00}]', 'CLOSED', 1797798773190, NULL, NULL, NULL, '2026-12-21 03:32:53', '2026-12-21 03:32:53'),
('FT-7d4baa8c7ce145caad9880cc5cbcace8', 101, NULL, 38, 1, 25000.00, '[{\"productId\":\"ETOL-004\",\"name\":\"TapCash\",\"quantity\":1,\"price\":25000.00}]', 'PAID', 1797799496086, NULL, NULL, 10, '2026-12-21 03:44:56', '2026-12-21 03:45:29'),
('FT-ad114906be6844b187439cc7ad58f496', 101, NULL, 29, 1, 25000.00, '[{\"productId\":\"ETOL-004\",\"name\":\"TapCash\",\"quantity\":1,\"price\":25000.00}]', 'CLOSED', 1797798843227, NULL, NULL, NULL, '2026-12-21 03:34:03', '2026-12-21 03:34:03'),
('FT-b55a2f74ff434e83b29c35cd2165034d', 101, NULL, 38, 1, 25000.00, '[{\"productId\":\"ETOL-003\",\"name\":\"e-Money Mandiri\",\"quantity\":1,\"price\":25000.00}]', 'PAID', 1797799383654, NULL, NULL, 9, '2026-12-21 03:43:03', '2026-12-21 03:43:54'),
('FT-f982445a78d94b89bff62a02f6ce5205', 101, NULL, 29, 1, 25000.00, '[{\"productId\":\"ETOL-004\",\"name\":\"TapCash\",\"quantity\":1,\"price\":25000.00}]', 'PAID', 1797799036359, NULL, NULL, 8, '2026-12-21 03:37:16', '2026-12-21 03:41:21');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `transaction_id` int(16) NOT NULL,
  `user_id` int(16) NOT NULL,
  `account_id` int(16) NOT NULL,
  `category_id` int(16) NOT NULL,
  `transaction_name` varchar(100) DEFAULT NULL,
  `amount` decimal(18,2) NOT NULL,
  `transaction_type` enum('income','expense') NOT NULL,
  `transaction_date` datetime DEFAULT current_timestamp(),
  `note` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`transaction_id`, `user_id`, `account_id`, `category_id`, `transaction_name`, `amount`, `transaction_type`, `transaction_date`, `note`) VALUES
(2, 1, 1, 1, 'Gaji Bulan Ini', 3000000.00, 'income', '2026-06-01 09:00:00', 'Gaji utama'),
(4, 1, 1, 4, 'Bonus Proyek', 500000.00, 'income', '2026-06-05 10:00:00', 'Bonus'),
(8, 1, 1, 9, 'Bayar Listrik', 150000.00, 'expense', '2026-06-05 20:00:00', 'Tagihan'),
(10, 1, 1, 12, 'Kursus Online', 200000.00, 'expense', '2026-06-07 10:30:00', 'Belajar'),
(11, 1, 1, 1, 'Gaji Bulan Lalu', 2800000.00, 'income', '2026-05-10 09:00:00', 'Gaji bulan lalu'),
(13, 1, 1, 6, 'Makan Bulan Lalu', 300000.00, 'expense', '2026-05-11 12:00:00', 'Makan'),
(15, 1, 1, 9, 'Tagihan Internet', 250000.00, 'expense', '2026-05-20 20:00:00', 'Internet'),
(16, 2, 3, 1, 'Gaji Carissa', 4000000.00, 'income', '2026-06-01 09:00:00', 'Gaji'),
(17, 2, 3, 6, 'Makan Carissa', 50000.00, 'expense', '2026-06-02 12:00:00', 'Makan'),
(18, 3, 4, 1, 'Gaji Tasya', 3500000.00, 'income', '2026-06-01 09:00:00', 'Gaji'),
(19, 3, 4, 8, 'Belanja Tasya', 300000.00, 'expense', '2026-06-03 15:00:00', 'Shopping'),
(20, 1, 1, 1, 'uang', 1000.00, 'income', '2026-06-05 16:35:58', 'SADSA'),
(21, 1, 1, 1, 'AADA', 1111.00, 'expense', '2026-06-05 16:36:39', ''),
(22, 1, 1, 1, 'aw', 1.00, 'income', '2026-06-05 16:56:00', '1dasd'),
(24, 1, 11, 11, 'uang', 22131.00, 'income', '2026-06-13 11:21:29', 'dad'),
(25, 1, 11, 11, 'uang', 22131.00, 'income', '2026-06-13 11:21:49', 'dad'),
(26, 1, 1, 6, 'aw', 1231.00, 'income', '2026-06-13 11:29:38', 'da'),
(28, 1, 1, 4, 'adad', 22131.00, 'income', '2026-06-01 00:00:00', 'ada'),
(30, 1, 11, 2, 'q', 21.00, 'income', '2026-06-12 00:00:00', 'e'),
(31, 1, 1, 8, 'a', 221.00, 'income', '2026-06-15 00:00:00', 'dad'),
(32, 1, 11, 11, 'adadadad', 312.00, 'income', '2026-06-15 00:00:00', 'Dddas'),
(33, 1, 1, 8, 'aw', 231.00, 'income', '2026-06-15 00:00:00', 'edqe'),
(34, 1, 1, 8, 'adada', 12.00, 'income', '2026-06-15 00:00:00', 'adef'),
(35, 1, 1, 11, 'ad', 24.00, 'income', '2026-06-15 00:00:00', 'eq'),
(36, 1, 11, 12, '1', 11000.00, 'income', '2026-06-15 00:00:00', 'da'),
(37, 1, 1, 12, 'adaa', 12000.00, 'expense', '2026-06-15 00:00:00', 'eae'),
(38, 1, 1, 12, 'e', 12222.00, 'income', '2026-06-15 00:00:00', 'liat total di dashboard'),
(39, 1, 1, 6, 'mcd', 1212121121.00, 'expense', '2026-06-15 00:00:00', 'hahaha'),
(40, 1, 11, 6, 'dad', 21.00, 'income', '2026-06-15 00:00:00', 'edq'),
(41, 1, 12, 6, 'da', 2121.00, 'expense', '2026-06-15 00:00:00', 'eeqe'),
(42, 1, 11, 9, 'a', 11000.00, 'expense', '2026-06-15 00:00:00', 'asd'),
(43, 1, 1, 1, 'q12', 4131.00, 'expense', '2026-06-15 13:42:36', ''),
(44, 1, 1, 1, '1', 1.00, 'income', '2026-06-15 13:42:48', ''),
(46, 1, 1, 1, '1', 1.00, 'expense', '2026-06-15 13:43:38', ''),
(49, 1, 1, 6, '1', 1213.00, 'income', '2026-06-15 00:00:00', 'd'),
(50, 1, 11, 9, 'e', 580000.00, 'expense', '2026-06-15 00:00:00', 'ed'),
(51, 1, 1, 9, '1', 100000.00, 'expense', '2026-06-15 00:00:00', 'ggg'),
(52, 1, 1, 9, 'das', 12000.00, 'expense', '2026-06-15 00:00:00', 'liat total di dashboard'),
(53, 1, 1, 8, 'd', 323.00, 'income', '2026-06-15 00:00:00', 'da'),
(54, 1, 1, 9, 'as', 412.00, 'expense', '2026-06-15 00:00:00', 'd'),
(55, 1, 11, 7, 'd', 800000.00, 'income', '2026-06-15 00:00:00', 'e'),
(56, 1, 20, 8, 'd', 780001.00, 'income', '2026-06-15 00:00:00', 'd'),
(57, 1, 20, 8, 'aw', 780001.00, 'income', '2026-06-15 00:00:00', 'e'),
(58, 1, 1, 8, '1', 999.00, 'expense', '2026-06-16 00:00:00', 'ini baru'),
(59, 1, 20, 8, 'aaaaa', 999002.00, 'expense', '2026-06-16 00:00:00', 'coj'),
(60, 1, 19, 8, 'a', 2000.00, 'expense', '2026-06-16 00:00:00', 'coba'),
(61, 1, 20, 8, 'aw', 12000.00, 'expense', '2026-06-16 16:57:38', 'k'),
(62, 1, 12, 7, 'mobil', 10000.00, 'income', '2026-06-16 16:58:24', 'coba'),
(63, 1, 19, 7, 'aw', 10000.00, 'expense', '2026-06-16 16:59:25', 'jhj'),
(64, 1, 11, 8, 'aw', 12000.00, 'expense', '2026-06-18 20:43:06', 'dada'),
(65, 1, 11, 8, 'a', 21212.00, 'expense', '2026-06-18 21:11:19', 'd'),
(66, 1, 1, 8, 'a', 1000000.00, 'expense', '2026-06-18 21:11:49', 'ffff'),
(67, 1, 1, 7, 'aw', 111.00, 'expense', '2026-06-18 21:12:17', 'sdfs'),
(68, 1, 25, 1, 'ad', 10000.00, 'expense', '2026-06-19 11:11:11', 'coba deh'),
(69, 1, 11, 1, 'aw', 12000.00, 'expense', '2026-06-19 11:13:33', 'a'),
(70, 1, 19, 7, 'f', 12000.00, 'expense', '2026-06-19 11:14:41', 'ff'),
(71, 2, 3, 9, 'aw', 12000.00, 'expense', '2026-06-19 14:43:20', 'ahahaha'),
(72, 2, 3, 7, 'a', 30000.00, 'expense', '2026-06-19 14:53:03', 'liat total di dashboard'),
(73, 2, 3, 1, 'aw', 12000.00, 'expense', '2026-06-19 14:54:28', 'dad'),
(74, 1, 1, 9, 'a', 910000000000.00, 'income', '2026-09-21 18:13:51', 'dad'),
(75, 1, 1, 9, 'aw', 1000000.00, 'expense', '2026-09-21 18:14:24', 'hahaha'),
(76, 101, 29, 13, 'Gaji Bulanan', 800000.00, 'income', '2026-10-12 18:11:52', 'Data dummy'),
(77, 101, 29, 14, 'Makan Siang', 50000.00, 'expense', '2026-10-14 18:11:52', 'Data dummy'),
(78, 101, 30, 15, 'Ojek Online', 30000.00, 'expense', '2026-10-17 18:11:52', 'Data dummy'),
(79, 102, 31, 13, 'Gaji Bulanan', 800000.00, 'income', '2026-10-12 18:11:52', 'Data dummy'),
(80, 102, 31, 14, 'Makan Siang', 50000.00, 'expense', '2026-10-14 18:11:52', 'Data dummy'),
(81, 102, 32, 15, 'Ojek Online', 30000.00, 'expense', '2026-10-17 18:11:52', 'Data dummy'),
(82, 103, 33, 13, 'Gaji Bulanan', 800000.00, 'income', '2026-10-12 18:11:52', 'Data dummy'),
(83, 103, 33, 14, 'Makan Siang', 50000.00, 'expense', '2026-10-14 18:11:52', 'Data dummy'),
(84, 103, 34, 15, 'Ojek Online', 30000.00, 'expense', '2026-10-17 18:11:52', 'Data dummy'),
(85, 104, 35, 13, 'Gaji Bulanan', 800000.00, 'income', '2026-10-12 18:11:52', 'Data dummy'),
(86, 104, 35, 14, 'Makan Siang', 50000.00, 'expense', '2026-10-14 18:11:52', 'Data dummy'),
(87, 104, 36, 15, 'Ojek Online', 30000.00, 'expense', '2026-10-17 18:11:52', 'Data dummy'),
(88, 101, 29, 14, 'aw', 0.00, 'income', '2026-11-17 21:02:53', 'Dddas'),
(89, 101, 30, 8, 'beli baju', 0.00, 'income', '2026-11-17 21:03:40', 'beli baju mewah'),
(90, 102, 32, 15, 'aw', 12000.00, 'expense', '2026-12-20 00:30:01', 'd'),
(91, 101, 30, 7, 'aw', 12000.00, 'expense', '2026-12-20 00:43:21', ''),
(92, 101, 30, 7, 'aw', 12000.00, 'income', '2026-12-20 00:44:20', ''),
(93, 101, 38, 4, 'gaji', 3000000.00, 'income', '2026-12-20 00:47:12', ''),
(94, 101, 30, 8, 'E-Money Shop #6', 50000.00, 'expense', '2026-12-21 02:55:32', 'Pembelian kartu e-money'),
(95, 101, 38, 8, 'E-Money Shop #7', 25000.00, 'expense', '2026-12-21 02:56:44', 'Pembelian kartu e-money'),
(96, 101, 29, 8, 'E-Money Shop #8', 25000.00, 'expense', '2026-12-21 03:41:21', 'Midtrans FT-f982445a78d94b89bff62a02f6ce5205'),
(97, 101, 38, 8, 'E-Money Shop #9', 25000.00, 'expense', '2026-12-21 03:43:54', 'Midtrans FT-b55a2f74ff434e83b29c35cd2165034d'),
(98, 101, 38, 8, 'E-Money Shop #10', 25000.00, 'expense', '2026-12-21 03:45:29', 'Midtrans FT-7d4baa8c7ce145caad9880cc5cbcace8');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(16) NOT NULL,
  `username` varchar(100) DEFAULT NULL,
  `email` varchar(30) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `email`, `password`) VALUES
(1, 'tasyaa', 'tasya@gmail.com', 'a'),
(2, 'tasya2a', 'tasya.2@gmail.com', 'fintrack102'),
(3, 'nevy3', 'nevy.3@gmail.com', 'fintrack103'),
(4, 'kevin4', 'kevin.4@gmail.com', 'fintrack104'),
(5, 'julio5', 'julio.5@gmail.com', 'fintrack105'),
(6, 'nevy6', 'nevy.6@gmail.com', 'fintrack106'),
(7, 'tasya7', 'tasya.7@gmail.com', 'fintrack107'),
(8, 'tasya8', 'tasya.8@gmail.com', 'fintrack108'),
(9, 'carissa9', 'carissa.9@gmail.com', 'fintrack109'),
(10, 'kevin10', 'kevin.10@gmail.com', 'fintrack110'),
(11, 'misael11', 'misael.11@gmail.com', 'fintrack111'),
(12, 'raka12', 'raka.12@gmail.com', 'fintrack112'),
(13, 'aulia13', 'aulia.13@gmail.com', 'fintrack113'),
(14, 'andi14', 'andi.14@gmail.com', 'fintrack114'),
(15, 'aulia15', 'aulia.15@gmail.com', 'fintrack115'),
(16, 'julio16', 'julio.16@gmail.com', 'fintrack116'),
(17, 'putri17', 'putri.17@gmail.com', 'fintrack117'),
(18, 'raka18', 'raka.18@gmail.com', 'fintrack118'),
(19, 'misael19', 'misael.19@gmail.com', 'fintrack119'),
(20, 'misael20', 'misael.20@gmail.com', 'fintrack120'),
(21, 'jingga21', 'jingga.21@gmail.com', 'fintrack121'),
(22, 'andi22', 'andi.22@gmail.com', 'fintrack122'),
(23, 'aulia23', 'aulia.23@gmail.com', 'fintrack123'),
(24, 'andi24', 'andi.24@gmail.com', 'fintrack124'),
(25, 'salsa25', 'salsa.25@gmail.com', 'fintrack125'),
(26, 'raka26', 'raka.26@gmail.com', 'fintrack126'),
(27, 'jingga27', 'jingga.27@gmail.com', 'fintrack127'),
(28, 'salsa28', 'salsa.28@gmail.com', 'fintrack128'),
(29, 'julio29', 'julio.29@gmail.com', 'fintrack129'),
(30, 'aulia30', 'aulia.30@gmail.com', 'fintrack130'),
(31, 'nevy31', 'nevy.31@gmail.com', 'fintrack131'),
(32, 'aila32', 'aila.32@gmail.com', 'fintrack132'),
(33, 'aila33', 'aila.33@gmail.com', 'fintrack133'),
(34, 'putri34', 'putri.34@gmail.com', 'fintrack134'),
(35, 'andi35', 'andi.35@gmail.com', 'fintrack135'),
(36, 'carissa36', 'carissa.36@gmail.com', 'fintrack136'),
(37, 'nevy37', 'nevy.37@gmail.com', 'fintrack137'),
(38, 'tasya38', 'tasya.38@gmail.com', 'fintrack138'),
(39, 'nevy39', 'nevy.39@gmail.com', 'fintrack139'),
(40, 'salsa40', 'salsa.40@gmail.com', 'fintrack140'),
(41, 'aila41', 'aila.41@gmail.com', 'fintrack141'),
(42, 'aila42', 'aila.42@gmail.com', 'fintrack142'),
(43, 'salsa43', 'salsa.43@gmail.com', 'fintrack143'),
(44, 'putri44', 'putri.44@gmail.com', 'fintrack144'),
(45, 'aila45', 'aila.45@gmail.com', 'fintrack145'),
(46, 'andi46', 'andi.46@gmail.com', 'fintrack146'),
(47, 'nevy47', 'nevy.47@gmail.com', 'fintrack147'),
(48, 'julio48', 'julio.48@gmail.com', 'fintrack148'),
(49, 'salsa49', 'salsa.49@gmail.com', 'fintrack149'),
(50, 'anisa50', 'anisa.50@gmail.com', 'fintrack150'),
(51, 'user1', 'user1@mail.com', 'fintrack101'),
(52, 'user2', 'user2@mail.com', 'fintrack102'),
(53, 'user3', 'user3@mail.com', 'fintrack103'),
(54, 'user4', 'user4@mail.com', 'fintrack104'),
(55, 'user5', 'user5@mail.com', 'fintrack105'),
(56, 'user6', 'user6@mail.com', 'fintrack106'),
(57, 'user7', 'user7@mail.com', 'fintrack107'),
(58, 'user8', 'user8@mail.com', 'fintrack108'),
(59, 'user9', 'user9@mail.com', 'fintrack109'),
(60, 'user10', 'user10@mail.com', 'fintrack110'),
(61, 'user11', 'user11@mail.com', 'fintrack111'),
(62, 'user12', 'user12@mail.com', 'fintrack112'),
(63, 'user13', 'user13@mail.com', 'fintrack113'),
(64, 'user14', 'user14@mail.com', 'fintrack114'),
(65, 'user15', 'user15@mail.com', 'fintrack115'),
(66, 'user16', 'user16@mail.com', 'fintrack116'),
(67, 'user17', 'user17@mail.com', 'fintrack117'),
(68, 'user18', 'user18@mail.com', 'fintrack118'),
(69, 'user19', 'user19@mail.com', 'fintrack119'),
(70, 'user20', 'user20@mail.com', 'fintrack120'),
(71, 'user21', 'user21@mail.com', 'fintrack121'),
(72, 'user22', 'user22@mail.com', 'fintrack122'),
(73, 'user23', 'user23@mail.com', 'fintrack123'),
(74, 'user24', 'user24@mail.com', 'fintrack124'),
(75, 'user25', 'user25@mail.com', 'fintrack125'),
(76, 'user26', 'user26@mail.com', 'fintrack126'),
(77, 'user27', 'user27@mail.com', 'fintrack127'),
(78, 'user28', 'user28@mail.com', 'fintrack128'),
(79, 'user29', 'user29@mail.com', 'fintrack129'),
(80, 'user30', 'user30@mail.com', 'fintrack130'),
(81, 'user31', 'user31@mail.com', 'fintrack131'),
(82, 'user32', 'user32@mail.com', 'fintrack132'),
(83, 'user33', 'user33@mail.com', 'fintrack133'),
(84, 'user34', 'user34@mail.com', 'fintrack134'),
(85, 'user35', 'user35@mail.com', 'fintrack135'),
(86, 'user36', 'user36@mail.com', 'fintrack136'),
(87, 'user37', 'user37@mail.com', 'fintrack137'),
(88, 'user38', 'user38@mail.com', 'fintrack138'),
(89, 'user39', 'user39@mail.com', 'fintrack139'),
(90, 'user40', 'user40@mail.com', 'fintrack140'),
(91, 'user41', 'user41@mail.com', 'fintrack141'),
(92, 'user42', 'user42@mail.com', 'fintrack142'),
(93, 'user43', 'user43@mail.com', 'fintrack143'),
(94, 'user44', 'user44@mail.com', 'fintrack144'),
(95, 'user45', 'user45@mail.com', 'fintrack145'),
(96, 'user46', 'user46@mail.com', 'fintrack146'),
(97, 'user47', 'user47@mail.com', 'fintrack147'),
(98, 'user48', 'user48@mail.com', 'fintrack148'),
(99, 'user49', 'user49@mail.com', 'fintrack149'),
(100, 'user50', 'user50@mail.com', 'fintrack150'),
(101, 'chika', 'chika@gmail.com', '$2a$12$pc2MYzGKPpx1ED3OofAxeOaGEEXfJ0qFJku1Whw6VvZ5oE0FxFiPa'),
(102, 'demo_andi', 'andi.demo@example.com', '$2a$12$EaHNei3tD12WL9eLmYNflOYZbyuAuV3q9ENa77ftGUdvJ/20cSaqO'),
(103, 'demo_sinta', 'sinta.demo@example.com', '$2a$12$oZTKyzRUF6WrUsmPME2bFOnhPXmc4l.CgZbUY67wS2AmA.LjiVHNC'),
(104, 'demo_budi', 'budi.demo@example.com', '$2a$12$NW40rU2Antk4ocOiBAEon.IRxPh8iVGsP/7RmOtkTY0ZWJQnz1Hd2');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `account_wallets`
--
ALTER TABLE `account_wallets`
  ADD PRIMARY KEY (`account_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `analysis`
--
ALTER TABLE `analysis`
  ADD PRIMARY KEY (`analysis_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `largest_category_id` (`largest_category_id`);

--
-- Indexes for table `analysis_category_percentage`
--
ALTER TABLE `analysis_category_percentage`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `Unique_analysis_category` (`analysis_id`,`category_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `banks`
--
ALTER TABLE `banks`
  ADD PRIMARY KEY (`bank_id`),
  ADD UNIQUE KEY `bank_name` (`bank_name`);

--
-- Indexes for table `budgets`
--
ALTER TABLE `budgets`
  ADD PRIMARY KEY (`budget_id`),
  ADD UNIQUE KEY `Unique_budget_user_category` (`user_id`,`category_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`cart_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `cart_details`
--
ALTER TABLE `cart_details`
  ADD PRIMARY KEY (`cart_id`,`product_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `Unique_category_name_type` (`name`,`type`);

--
-- Indexes for table `ewallet`
--
ALTER TABLE `ewallet`
  ADD PRIMARY KEY (`account_id`),
  ADD UNIQUE KEY `Unique_wallet` (`account_id`,`provider_name`,`account_number`);

--
-- Indexes for table `favorites`
--
ALTER TABLE `favorites`
  ADD PRIMARY KEY (`user_id`,`product_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`notification_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `budget_id` (`budget_id`);

--
-- Indexes for table `physical_wallet`
--
ALTER TABLE `physical_wallet`
  ADD PRIMARY KEY (`account_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `bank_id` (`bank_id`);

--
-- Indexes for table `profiles`
--
ALTER TABLE `profiles`
  ADD PRIMARY KEY (`profile_id`),
  ADD UNIQUE KEY `user_id` (`user_id`),
  ADD UNIQUE KEY `Unique_profiles_user` (`user_id`);

--
-- Indexes for table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`report_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `account_id` (`account_id`);

--
-- Indexes for table `sales`
--
ALTER TABLE `sales`
  ADD PRIMARY KEY (`sale_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `sale_details`
--
ALTER TABLE `sale_details`
  ADD PRIMARY KEY (`sale_id`,`product_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `shop_payments`
--
ALTER TABLE `shop_payments`
  ADD PRIMARY KEY (`order_id`),
  ADD UNIQUE KEY `active_user` (`active_user`),
  ADD UNIQUE KEY `sale_id` (`sale_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`transaction_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `account_id` (`account_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `Unique_users_email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `account_wallets`
--
ALTER TABLE `account_wallets`
  MODIFY `account_id` int(16) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT for table `analysis`
--
ALTER TABLE `analysis`
  MODIFY `analysis_id` int(16) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `analysis_category_percentage`
--
ALTER TABLE `analysis_category_percentage`
  MODIFY `id` int(16) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `banks`
--
ALTER TABLE `banks`
  MODIFY `bank_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `budgets`
--
ALTER TABLE `budgets`
  MODIFY `budget_id` int(16) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `cart_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(16) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `notification_id` int(16) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `profiles`
--
ALTER TABLE `profiles`
  MODIFY `profile_id` int(16) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `report_id` int(16) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `sales`
--
ALTER TABLE `sales`
  MODIFY `sale_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `transaction_id` int(16) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=99;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(16) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=107;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `account_wallets`
--
ALTER TABLE `account_wallets`
  ADD CONSTRAINT `account_wallets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `analysis`
--
ALTER TABLE `analysis`
  ADD CONSTRAINT `analysis_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `analysis_ibfk_2` FOREIGN KEY (`largest_category_id`) REFERENCES `categories` (`category_id`) ON DELETE SET NULL;

--
-- Constraints for table `analysis_category_percentage`
--
ALTER TABLE `analysis_category_percentage`
  ADD CONSTRAINT `analysis_category_percentage_ibfk_1` FOREIGN KEY (`analysis_id`) REFERENCES `analysis` (`analysis_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `analysis_category_percentage_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON DELETE CASCADE;

--
-- Constraints for table `budgets`
--
ALTER TABLE `budgets`
  ADD CONSTRAINT `budgets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `budgets_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON DELETE SET NULL;

--
-- Constraints for table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `cart_details`
--
ALTER TABLE `cart_details`
  ADD CONSTRAINT `cart_details_ibfk_1` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`cart_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_details_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Constraints for table `ewallet`
--
ALTER TABLE `ewallet`
  ADD CONSTRAINT `ewallet_ibfk_1` FOREIGN KEY (`account_id`) REFERENCES `account_wallets` (`account_id`) ON DELETE CASCADE;

--
-- Constraints for table `favorites`
--
ALTER TABLE `favorites`
  ADD CONSTRAINT `favorites_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `favorites_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `notifications_ibfk_2` FOREIGN KEY (`budget_id`) REFERENCES `budgets` (`budget_id`) ON DELETE CASCADE;

--
-- Constraints for table `physical_wallet`
--
ALTER TABLE `physical_wallet`
  ADD CONSTRAINT `physical_wallet_ibfk_1` FOREIGN KEY (`account_id`) REFERENCES `account_wallets` (`account_id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`bank_id`) REFERENCES `banks` (`bank_id`);

--
-- Constraints for table `profiles`
--
ALTER TABLE `profiles`
  ADD CONSTRAINT `profiles_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `reports`
--
ALTER TABLE `reports`
  ADD CONSTRAINT `reports_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reports_ibfk_2` FOREIGN KEY (`account_id`) REFERENCES `account_wallets` (`account_id`) ON DELETE CASCADE;

--
-- Constraints for table `sales`
--
ALTER TABLE `sales`
  ADD CONSTRAINT `sales_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `sale_details`
--
ALTER TABLE `sale_details`
  ADD CONSTRAINT `sale_details_ibfk_1` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`sale_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_details_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Constraints for table `shop_payments`
--
ALTER TABLE `shop_payments`
  ADD CONSTRAINT `shop_payments_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transactions_ibfk_2` FOREIGN KEY (`account_id`) REFERENCES `account_wallets` (`account_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transactions_ibfk_3` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
