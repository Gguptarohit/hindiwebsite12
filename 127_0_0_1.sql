-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 24, 2026 at 06:25 PM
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
-- Database: `clothing_store`
--
CREATE DATABASE IF NOT EXISTS `clothing_store` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `clothing_store`;

-- --------------------------------------------------------

--
-- Table structure for table `cart_items`
--

CREATE TABLE `cart_items` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `variant_id` int(11) DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart_items`
--

INSERT INTO `cart_items` (`id`, `user_id`, `product_id`, `variant_id`, `quantity`, `created_at`) VALUES
(21, 1, 21, NULL, 1, '2026-03-12 16:34:44'),
(22, 1, 21, NULL, 1, '2026-03-12 16:35:04'),
(25, 1, 20, NULL, 4, '2026-03-12 16:45:12'),
(26, 1, 20, NULL, 2, '2026-03-12 16:45:14'),
(27, 1, 46, NULL, 3, '2026-03-14 16:40:54'),
(28, 1, 46, NULL, 1, '2026-03-14 16:40:55'),
(29, 1, 46, NULL, 1, '2026-03-15 08:59:51'),
(30, 1, 45, NULL, 1, '2026-03-15 08:59:54'),
(31, 1, 44, NULL, 1, '2026-03-15 08:59:55'),
(32, 1, 46, NULL, 1, '2026-03-21 10:40:12');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `image_url`, `created_at`) VALUES
(1, 'Men', 'men', 'Men\'s clothing collection', NULL, '2026-03-07 17:22:32'),
(2, 'Women', 'women', 'Women\'s clothing collection', NULL, '2026-03-07 17:22:32'),
(3, 'New Arrivals', 'new-arrivals', 'Latest fashion arrivals', NULL, '2026-03-07 17:22:32'),
(4, 'Sale', 'sale', 'Discounted items', NULL, '2026-03-07 17:22:32'),
(5, 'Accessories', 'accessories', 'Fashion accessories', NULL, '2026-03-07 17:22:32'),
(7, 'gyanshu', 'gym ', 'sdfvgb fv ', NULL, '2026-03-12 15:54:49'),
(8, 'Rekha Raju Gupta', 'fghn ', 'frghn dfg', NULL, '2026-03-12 15:55:12');

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `id` int(11) NOT NULL,
  `code` varchar(50) NOT NULL,
  `discount_type` enum('percentage','fixed') NOT NULL,
  `discount_value` decimal(10,2) NOT NULL,
  `minimum_amount` decimal(10,2) DEFAULT NULL,
  `maximum_discount` decimal(10,2) DEFAULT NULL,
  `usage_limit` int(11) DEFAULT NULL,
  `used_count` int(11) DEFAULT 0,
  `valid_from` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `valid_until` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `coupons`
--

INSERT INTO `coupons` (`id`, `code`, `discount_type`, `discount_value`, `minimum_amount`, `maximum_discount`, `usage_limit`, `used_count`, `valid_from`, `valid_until`, `is_active`, `created_at`) VALUES
(3, 'TEST1773505273', 'percentage', 15.00, 1000.00, 500.00, 10, 0, '2024-02-29 18:30:00', '2024-12-30 18:30:00', 1, '2026-03-14 16:21:13'),
(4, 'TEST_PARTIAL1773505273', 'fixed', 50.00, NULL, NULL, NULL, 0, '2026-03-14 16:21:13', '2026-03-14 16:21:13', 1, '2026-03-14 16:21:13'),
(5, 'MAX12@F', 'percentage', 4.00, 456.00, 5.00, 47, 0, '2026-05-04 18:30:00', '2026-05-11 18:30:00', 1, '2026-03-14 16:31:08');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `order_number` varchar(50) NOT NULL,
  `user_id` int(11) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `status` enum('pending','confirmed','processing','shipped','out_for_delivery','delivered','cancelled') DEFAULT 'pending',
  `payment_status` enum('pending','paid','failed','refunded') DEFAULT 'pending',
  `payment_method` varchar(50) DEFAULT NULL,
  `shipping_address` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`shipping_address`)),
  `billing_address` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`billing_address`)),
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `order_number`, `user_id`, `total_amount`, `status`, `payment_status`, `payment_method`, `shipping_address`, `billing_address`, `notes`, `created_at`, `updated_at`) VALUES
(1, 'ORD202603079007', 1, 219.96, 'pending', 'pending', 'cod', '{\"name\":\"Rekha Raju Gupta\",\"phone\":\"9730983411\",\"address\":\"djilehdcsdz.hf sehf\",\"city\":\"mumbai\",\"state\":\"Maharashtra\",\"postal_code\":\"401208\"}', '{\"name\":\"Rekha Raju Gupta\",\"phone\":\"9730983411\",\"address\":\"djilehdcsdz.hf sehf\",\"city\":\"mumbai\",\"state\":\"Maharashtra\",\"postal_code\":\"401208\"}', NULL, '2026-03-07 18:15:36', '2026-03-07 18:15:36'),
(2, 'ORD202603127823', 1, 819.63, 'pending', 'pending', 'razorpay', '{\"name\":\"Rekha Raju Gupta\",\"phone\":\"9730983411\",\"address\":\"kerjnsf.f\",\"city\":\"mumbai\",\"state\":\"Maharashtra\",\"postal_code\":\"401208\"}', '{\"name\":\"Rekha Raju Gupta\",\"phone\":\"9730983411\",\"address\":\"kerjnsf.f\",\"city\":\"mumbai\",\"state\":\"Maharashtra\",\"postal_code\":\"401208\"}', NULL, '2026-03-12 13:02:47', '2026-03-12 13:02:47'),
(3, 'ORD202603129506', 1, 299.88, 'confirmed', 'paid', 'razorpay', '{\"name\":\"Rekha Raju Gupta\",\"phone\":\"9730983411\",\"address\":\"kerjnsf.f\",\"city\":\"mumbai\",\"state\":\"Maharashtra\",\"postal_code\":\"401208\"}', '{\"name\":\"Rekha Raju Gupta\",\"phone\":\"9730983411\",\"address\":\"kerjnsf.f\",\"city\":\"mumbai\",\"state\":\"Maharashtra\",\"postal_code\":\"401208\"}', NULL, '2026-03-12 13:07:16', '2026-03-12 13:53:11'),
(4, 'ORD202603129527', 1, 239.91, 'confirmed', 'pending', 'cod', '{\"name\":\"Rekha Raju Gupta\",\"phone\":\"9730983411\",\"address\":\"golden palace alkapuri naleshwar mandir\",\"city\":\"mumbai\",\"state\":\"Maharashtra\",\"postal_code\":\"401208\"}', '{\"name\":\"Rekha Raju Gupta\",\"phone\":\"9730983411\",\"address\":\"golden palace alkapuri naleshwar mandir\",\"city\":\"mumbai\",\"state\":\"Maharashtra\",\"postal_code\":\"401208\"}', NULL, '2026-03-12 13:17:44', '2026-03-12 13:53:06'),
(5, 'ORD202603127577', 1, 8.00, 'processing', 'paid', 'razorpay', '{\"name\":\"Rekha Raju Gupta\",\"phone\":\"9730983411\",\"address\":\"golden palace alkapuri naleshwar mandir\",\"city\":\"mumbai\",\"state\":\"Maharashtra\",\"postal_code\":\"401208\"}', '{\"name\":\"Rekha Raju Gupta\",\"phone\":\"9730983411\",\"address\":\"golden palace alkapuri naleshwar mandir\",\"city\":\"mumbai\",\"state\":\"Maharashtra\",\"postal_code\":\"401208\"}', NULL, '2026-03-12 13:55:11', '2026-03-12 13:55:23'),
(6, 'ORD202603127590', 2, 273.96, 'shipped', 'pending', 'cod', '{\"name\":\"gyandho\",\"phone\":\"9784561235\",\"address\":\"shfc n\",\"city\":\"virar\",\"state\":\"Maharashtra\",\"postal_code\":\"401208\"}', '{\"name\":\"gyandho\",\"phone\":\"9784561235\",\"address\":\"shfc n\",\"city\":\"virar\",\"state\":\"Maharashtra\",\"postal_code\":\"401208\"}', NULL, '2026-03-12 14:58:36', '2026-03-12 15:55:25');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) DEFAULT NULL,
  `variant_id` int(11) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `product_snapshot` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`product_snapshot`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `variant_id`, `quantity`, `price`, `product_snapshot`) VALUES
(1, 1, NULL, NULL, 1, 39.99, '{\"name\":\"Summer Dress\",\"slug\":\"summer-dress\",\"image\":null,\"size\":null,\"color\":null}'),
(2, 1, 2, NULL, 3, 59.99, '{\"name\":\"Denim Jeans\",\"slug\":\"denim-jeans\",\"image\":\"images\\/products\\/jeans-blue-1.jpg\",\"size\":null,\"color\":null}'),
(3, 2, 2, NULL, 1, 59.99, '{\"name\":\"Denim Jeans\",\"slug\":\"denim-jeans\",\"image\":\"images\\/products\\/jeans-blue-1.jpg\",\"size\":null,\"color\":null}'),
(4, 2, 1, NULL, 33, 19.99, '{\"name\":\"Classic T-Shirt\",\"slug\":\"classic-t-shirt\",\"image\":\"images\\/products\\/tshirt-black-1.jpg\",\"size\":null,\"color\":null}'),
(5, 2, 1, 2, 1, 19.99, '{\"name\":\"Classic T-Shirt\",\"slug\":\"classic-t-shirt\",\"image\":\"images\\/products\\/tshirt-black-1.jpg\",\"size\":\"M\",\"color\":\"Black\"}'),
(6, 2, 2, 7, 1, 59.99, '{\"name\":\"Denim Jeans\",\"slug\":\"denim-jeans\",\"image\":\"images\\/products\\/jeans-blue-1.jpg\",\"size\":\"L\",\"color\":\"Blue\"}'),
(7, 2, 1, NULL, 1, 19.99, '{\"name\":\"Classic T-Shirt\",\"slug\":\"classic-t-shirt\",\"image\":\"images\\/products\\/tshirt-black-1.jpg\",\"size\":null,\"color\":null}'),
(8, 3, NULL, NULL, 3, 39.99, '{\"name\":\"Summer Dress\",\"slug\":\"summer-dress\",\"image\":null,\"size\":null,\"color\":null}'),
(9, 3, 1, NULL, 9, 19.99, '{\"name\":\"Classic T-Shirt\",\"slug\":\"classic-t-shirt\",\"image\":\"images\\/products\\/tshirt-black-1.jpg\",\"size\":null,\"color\":null}'),
(10, 4, NULL, NULL, 3, 39.99, '{\"name\":\"Summer Dress\",\"slug\":\"summer-dress\",\"image\":null,\"size\":null,\"color\":null}'),
(11, 4, 1, NULL, 5, 19.99, '{\"name\":\"Classic T-Shirt\",\"slug\":\"classic-t-shirt\",\"image\":\"images\\/products\\/tshirt-black-1.jpg\",\"size\":null,\"color\":null}'),
(12, 4, 1, NULL, 1, 19.99, '{\"name\":\"Classic T-Shirt\",\"slug\":\"classic-t-shirt\",\"image\":\"images\\/products\\/tshirt-black-1.jpg\",\"size\":null,\"color\":null}'),
(13, 5, NULL, NULL, 1, 4.00, '{\"name\":\"gyanshu\",\"slug\":\"gyanshu\",\"image\":\"assets\\/images\\/prod_5_1773323419.jpg\",\"size\":null,\"color\":null}'),
(14, 5, NULL, NULL, 1, 4.00, '{\"name\":\"gyanshu\",\"slug\":\"gyanshu\",\"image\":\"assets\\/images\\/prod_5_1773323419.jpg\",\"size\":null,\"color\":null}'),
(15, 6, NULL, NULL, 1, 39.99, '{\"name\":\"Summer Dress\",\"slug\":\"summer-dress\",\"image\":null,\"size\":null,\"color\":null}'),
(16, 6, NULL, NULL, 1, 4.00, '{\"name\":\"gyanshu\",\"slug\":\"gyanshu\",\"image\":\"assets\\/images\\/prod_5_1773323419.jpg\",\"size\":null,\"color\":null}'),
(17, 6, 1, NULL, 1, 19.99, '{\"name\":\"Classic T-Shirt\",\"slug\":\"classic-t-shirt\",\"image\":\"images\\/products\\/tshirt-black-1.jpg\",\"size\":null,\"color\":null}'),
(18, 6, 2, NULL, 1, 59.99, '{\"name\":\"Denim Jeans\",\"slug\":\"denim-jeans\",\"image\":\"images\\/products\\/jeans-blue-1.jpg\",\"size\":null,\"color\":null}'),
(19, 6, NULL, NULL, 1, 149.99, '{\"name\":\"Leather Jacket\",\"slug\":\"leather-jacket\",\"image\":null,\"size\":null,\"color\":null}');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `specifications` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`specifications`)),
  `category_id` int(11) DEFAULT NULL,
  `brand` varchar(100) DEFAULT NULL,
  `base_price` decimal(10,2) NOT NULL,
  `discount_price` decimal(10,2) DEFAULT NULL,
  `stock_quantity` int(11) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `slug`, `description`, `specifications`, `category_id`, `brand`, `base_price`, `discount_price`, `stock_quantity`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Classic T-Shirt', 'classic-t-shirt', 'Comfortable cotton t-shirt perfect for everyday wear', NULL, 1, '', 789.00, 456.00, 49, 1, '2026-03-07 17:22:32', '2026-03-12 16:26:27'),
(2, 't-shirt ', 't-shirt-', 'Classic fit denim jeans with stretch comfort', NULL, 1, '', 754.00, 1000.00, 44, 1, '2026-03-07 17:22:32', '2026-03-12 16:26:00'),
(8, 't shirt', 't-shirt', 'Comfortable cotton t-shirt perfect for everyday wear', NULL, 1, '', 499.00, 1000.00, 45, 1, '2026-03-12 16:18:18', '2026-03-12 16:18:18'),
(14, 'tshirt1', 'tshirt1', 'Comfortable cotton t-shirt perfect for everyday wear', NULL, 1, '', 799.00, 2000.00, 45, 1, '2026-03-12 16:21:56', '2026-03-12 16:21:56'),
(15, 'tshirt2', 'tshirt2', 'Comfortable cotton t-shirt perfect for everyday wear', NULL, NULL, '', 799.00, 2000.00, 45, 1, '2026-03-12 16:22:27', '2026-03-12 16:22:27'),
(16, 'tshirt3', 'tshirt3', '', NULL, NULL, '', 599.00, 2000.00, 45, 1, '2026-03-12 16:22:56', '2026-03-12 16:22:56'),
(18, 'tshirt4', 'tshirt4', 'Comfortable cotton t-shirt perfect for everyday wear', NULL, NULL, '', 899.00, 2000.00, 45, 1, '2026-03-12 16:25:21', '2026-03-12 16:25:21'),
(19, 'tshirt5', 'tshirt5', 'Comfortable cotton t-shirt perfect for everyday wear', NULL, NULL, '', 899.00, 2000.00, 45, 1, '2026-03-12 16:26:59', '2026-03-12 16:26:59'),
(20, 'tshirt6', 'tshirt6', 'Comfortable cotton t-shirt perfect for everyday wear', NULL, NULL, '', 599.00, 1000.00, 45, 1, '2026-03-12 16:27:37', '2026-03-12 16:27:37'),
(21, 'tshirt8', 'tshirt8', 'Comfortable cotton t-shirt perfect for everyday wear', NULL, NULL, '', 899.00, 1000.00, 45, 1, '2026-03-12 16:29:01', '2026-03-12 16:29:01'),
(22, 'tshirt9', 'tshirt9', 'Comfortable cotton t-shirt perfect for everyday wear', NULL, 7, '', 899.00, 1000.00, 45, 1, '2026-03-12 16:40:31', '2026-03-12 16:40:31'),
(23, 'tshirt10', 'tshirt10', 'Comfortable cotton t-shirt perfect for everyday wear', NULL, 7, '', 899.00, 1000.00, 45, 1, '2026-03-12 16:41:10', '2026-03-14 15:58:17'),
(24, 'tshirt108', 'tshirt108', 'Comfortable cotton t-shirt perfect for everyday wear', NULL, 4, '', 899.00, 1000.00, 45, 1, '2026-03-12 16:44:02', '2026-03-12 16:44:02'),
(25, 'tshirt1087', 'tshirt1087', '', NULL, 7, '', 899.00, 1000.00, 45, 1, '2026-03-12 16:45:54', '2026-03-12 16:46:12'),
(26, 'tshirt1086', 'tshirt1086', 'Comfortable cotton t-shirt perfect for everyday wear', NULL, 7, '', 899.00, 1000.00, 45, 1, '2026-03-14 16:00:26', '2026-03-14 16:00:26'),
(27, 'tshirt10865', 'tshirt10865', 'Comfortable cotton t-shirt perfect for everyday wear', NULL, NULL, '', 899.00, 1000.00, 45, 1, '2026-03-14 16:00:42', '2026-03-14 16:00:42'),
(28, 'tshirt10864', 'tshirt10864', 'Comfortable cotton t-shirt perfect for everyday wear', NULL, NULL, '', 789.00, 1000.00, 45, 1, '2026-03-14 16:01:09', '2026-03-14 16:01:09'),
(29, 'tshirt10868', 'tshirt10868', 'Comfortable cotton t-shirt perfect for everyday wear', NULL, NULL, '', 789.00, 1000.00, 45, 1, '2026-03-14 16:01:42', '2026-03-14 16:01:42'),
(30, 'tshirt10869', 'tshirt10869', 'Comfortable cotton t-shirt perfect for everyday wear', NULL, NULL, '', 789.00, 1000.00, 45, 1, '2026-03-14 16:02:00', '2026-03-14 16:02:00'),
(33, 'tshirt10863', 'tshirt10863', 'Comfortable cotton t-shirt perfect for everyday wear', NULL, 1, '', 789.00, 1000.00, 45, 1, '2026-03-14 16:03:24', '2026-03-14 16:03:24'),
(34, 'tshirt108675', 'tshirt108675', 'Comfortable cotton t-shirt perfect for everyday wear', NULL, 1, '', 789.00, 1000.00, 45, 1, '2026-03-14 16:03:49', '2026-03-14 16:03:49'),
(35, 'tshirt1086754', 'tshirt1086754', 'Comfortable cotton t-shirt perfect for everyday wear', NULL, NULL, '', 789.00, 1000.00, 45, 1, '2026-03-14 16:04:17', '2026-03-14 16:04:17'),
(36, 'tshirt10867543', 'tshirt10867543', 'Comfortable cotton t-shirt perfect for everyday wear', NULL, NULL, '', 789.00, 1000.00, 45, 1, '2026-03-14 16:04:38', '2026-03-14 16:04:38'),
(37, 'tshirt108675436', 'tshirt108675436', 'Comfortable cotton t-shirt perfect for everyday wear', NULL, 1, '', 789.00, 1000.00, 45, 1, '2026-03-14 16:04:59', '2026-03-14 16:04:59'),
(38, 'tshirt1086754362', 'tshirt1086754362', 'Comfortable cotton t-shirt perfect for everyday wear', NULL, 1, '', 789.00, 1000.00, 45, 1, '2026-03-14 16:05:21', '2026-03-14 16:05:21'),
(39, 'tshirt108675436233', 'tshirt108675436233', 'Comfortable cotton t-shirt perfect for everyday wear', NULL, 1, '', 789.00, 1000.00, 45, 1, '2026-03-14 16:05:44', '2026-03-14 16:05:44'),
(40, 'tshirt1086754362332', 'tshirt1086754362332', 'Comfortable cotton t-shirt perfect for everyday wear', NULL, 1, '', 789.00, 1000.00, 45, 1, '2026-03-14 16:06:25', '2026-03-14 16:06:25'),
(42, 'tshirt108675436233212', 'tshirt108675436233212', 'Comfortable cotton t-shirt perfect for everyday wear', NULL, 1, '', 789.00, 1000.00, 45, 1, '2026-03-14 16:07:53', '2026-03-14 16:07:53'),
(44, 'tshirt14', 'tshirt14', 'Featured Products', NULL, 3, '', 789.00, 1000.00, 45, 1, '2026-03-14 16:11:39', '2026-03-14 16:11:39'),
(45, 'tshirt148', 'tshirt148', 'Featured Products', NULL, 4, '', 789.00, 1000.00, 45, 1, '2026-03-14 16:12:21', '2026-03-14 16:12:21'),
(46, 'tshirt1486', 'tshirt1486', 'gigaelhdae dakdlanjd', NULL, NULL, '', 789.00, 1000.00, 45, 1, '2026-03-14 16:40:27', '2026-03-14 16:40:27');

-- --------------------------------------------------------

--
-- Table structure for table `product_images`
--

CREATE TABLE `product_images` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `image_url` varchar(255) NOT NULL,
  `alt_text` varchar(255) DEFAULT NULL,
  `is_primary` tinyint(1) DEFAULT 0,
  `sort_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product_images`
--

INSERT INTO `product_images` (`id`, `product_id`, `image_url`, `alt_text`, `is_primary`, `sort_order`) VALUES
(11, 2, 'assets/images/prod_2_1773332091.jpeg', NULL, 1, 0),
(12, 1, 'assets/images/prod_1_1773332207.png', NULL, 1, 0),
(13, 1, 'assets/images/prod_1_1773332224.jpeg', NULL, 1, 0),
(14, 1, 'assets/images/prod_1_1773332236.jpeg', NULL, 1, 0),
(15, 1, 'assets/images/prod_1_1773332241.jpeg', NULL, 1, 0),
(16, 8, 'assets/images/prod_8_1773332298.jpeg', NULL, 1, 0),
(21, 14, 'assets/images/prod_14_1773332516.jpeg', NULL, 1, 0),
(22, 15, 'assets/images/prod_15_1773332547.jpeg', NULL, 1, 0),
(23, 16, 'assets/images/prod_16_1773332576.jpeg', NULL, 1, 0),
(24, 18, 'assets/images/prod_18_1773332721.jpeg', NULL, 1, 0),
(25, 19, 'assets/images/prod_19_1773332819.jpeg', NULL, 1, 0),
(26, 20, 'assets/images/prod_20_1773332857.jpeg', NULL, 1, 0),
(27, 21, 'assets/images/prod_21_1773332941.jpeg', NULL, 1, 0),
(28, 22, 'assets/images/prod_22_1773333631.jpeg', NULL, 1, 0),
(29, 23, 'assets/images/prod_23_1773333670.jpeg', NULL, 1, 0),
(30, 25, 'assets/images/prod_25_1773333954.jpeg', NULL, 1, 0),
(31, 25, 'assets/images/prod_25_1773333972.jpeg', NULL, 1, 0),
(32, 26, 'assets/images/prod_26_1773504026.jpeg', NULL, 1, 0),
(33, 27, 'assets/images/prod_27_1773504042.jpeg', NULL, 1, 0),
(34, 28, 'assets/images/prod_28_1773504069.jpeg', NULL, 1, 0),
(35, 29, 'assets/images/prod_29_1773504102.jpeg', NULL, 1, 0),
(36, 30, 'assets/images/prod_30_1773504120.jpeg', NULL, 1, 0),
(37, 33, 'assets/images/prod_33_1773504204.jpeg', NULL, 1, 0),
(38, 34, 'assets/images/prod_34_1773504229.jpeg', NULL, 1, 0),
(39, 35, 'assets/images/prod_35_1773504257.jpeg', NULL, 1, 0),
(40, 36, 'assets/images/prod_36_1773504278.jpeg', NULL, 1, 0),
(41, 37, 'assets/images/prod_37_1773504299.jpeg', NULL, 1, 0),
(42, 38, 'assets/images/prod_38_1773504321.jpeg', NULL, 1, 0),
(43, 39, 'assets/images/prod_39_1773504344.jpeg', NULL, 1, 0),
(44, 40, 'assets/images/prod_40_1773504385.jpeg', NULL, 1, 0),
(46, 42, 'assets/images/prod_42_1773504473.jpeg', NULL, 1, 0),
(48, 44, 'assets/images/prod_44_1773504699.jpeg', NULL, 1, 0),
(49, 45, 'assets/images/prod_45_1773504741.jpeg', NULL, 1, 0),
(50, 46, 'assets/images/prod_46_1773506427.jpeg', NULL, 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `product_variants`
--

CREATE TABLE `product_variants` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `size` enum('XS','S','M','L','XL','XXL') DEFAULT NULL,
  `color` varchar(50) DEFAULT NULL,
  `stock_quantity` int(11) DEFAULT 0,
  `price_adjustment` decimal(10,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product_variants`
--

INSERT INTO `product_variants` (`id`, `product_id`, `size`, `color`, `stock_quantity`, `price_adjustment`) VALUES
(1, 1, 'S', 'Black', 25, 0.00),
(2, 1, 'M', 'Black', 24, 0.00),
(3, 1, 'L', 'Black', 25, 0.00),
(4, 1, 'XL', 'Black', 25, 0.00),
(5, 2, 'S', 'Blue', 12, 0.00),
(6, 2, 'M', 'Blue', 13, 0.00),
(7, 2, 'L', 'Blue', 11, 0.00),
(8, 2, 'XL', 'Blue', 13, 0.00);

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `rating` int(11) DEFAULT NULL CHECK (`rating` >= 1 and `rating` <= 5),
  `review_text` text DEFAULT NULL,
  `is_verified` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `is_blocked` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password_hash`, `phone`, `created_at`, `updated_at`, `is_blocked`) VALUES
(1, 'Rekha Raju Gupta', 'grekhagupta4067@gmail.com', '$2y$10$QBoNnQNb63MrhWAwOTdZJOEN1iRVWvIUIZPvdV9gXMToHggYAzTeO', '9730983411', '2026-03-07 18:08:35', '2026-03-07 18:08:35', 0),
(2, 'gyanshu gupta', 'gyanshug658@gmail.com', '$2y$10$KKUW5sDvxP93xwnuBFU7l.q9udpnuefy9QxLUqzxWzekEeFzrqp/.', '9241471525', '2026-03-12 14:56:10', '2026-03-12 14:56:10', 0);

-- --------------------------------------------------------

--
-- Table structure for table `user_addresses`
--

CREATE TABLE `user_addresses` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `address` text NOT NULL,
  `city` varchar(100) NOT NULL,
  `state` varchar(100) NOT NULL,
  `postal_code` varchar(10) NOT NULL,
  `is_default` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wishlist_items`
--

CREATE TABLE `wishlist_items` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_cart_item` (`user_id`,`product_id`,`variant_id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `variant_id` (`variant_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_number` (`order_number`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `variant_id` (`variant_id`),
  ADD KEY `order_items_ibfk_2` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `product_images`
--
ALTER TABLE `product_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `product_variants`
--
ALTER TABLE `product_variants`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_review` (`product_id`,`user_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_addresses`
--
ALTER TABLE `user_addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `wishlist_items`
--
ALTER TABLE `wishlist_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_wishlist_item` (`user_id`,`product_id`),
  ADD KEY `product_id` (`product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT for table `product_images`
--
ALTER TABLE `product_images`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `product_variants`
--
ALTER TABLE `product_variants`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `user_addresses`
--
ALTER TABLE `user_addresses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wishlist_items`
--
ALTER TABLE `wishlist_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `cart_items_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_items_ibfk_3` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `order_items_ibfk_3` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);

--
-- Constraints for table `product_images`
--
ALTER TABLE `product_images`
  ADD CONSTRAINT `product_images_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_variants`
--
ALTER TABLE `product_variants`
  ADD CONSTRAINT `product_variants_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_addresses`
--
ALTER TABLE `user_addresses`
  ADD CONSTRAINT `user_addresses_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `wishlist_items`
--
ALTER TABLE `wishlist_items`
  ADD CONSTRAINT `wishlist_items_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `wishlist_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;
--
-- Database: `launch_legacys`
--
CREATE DATABASE IF NOT EXISTS `launch_legacys` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `launch_legacys`;

-- --------------------------------------------------------

--
-- Table structure for table `admin_users`
--

CREATE TABLE `admin_users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_users`
--

INSERT INTO `admin_users` (`id`, `username`, `password`, `email`, `created_at`) VALUES
(1, 'admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin@launchlegacys.com', '2026-02-25 18:15:23');

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `company` varchar(100) DEFAULT NULL,
  `service_type` varchar(50) DEFAULT NULL,
  `budget` varchar(50) DEFAULT NULL,
  `timeline` varchar(50) DEFAULT NULL,
  `message` text NOT NULL,
  `newsletter` tinyint(1) DEFAULT 0,
  `status` enum('new','read','replied') DEFAULT 'new',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact_messages`
--

INSERT INTO `contact_messages` (`id`, `first_name`, `last_name`, `email`, `phone`, `company`, `service_type`, `budget`, `timeline`, `message`, `newsletter`, `status`, `created_at`, `updated_at`) VALUES
(1, 'huhusjd', 'dskeked', 'gyanshug658@gmail.com', '+918087344923', 'gyanshu', 'business', '10000-25000', '3months', 'addjnlc  dslfjcs\'ajcdsf', 1, 'new', '2026-02-25 18:39:15', '2026-02-25 18:39:15'),
(2, 'Rekha', 'Gupta', 'grekhagupta4067@gmail.com', '+919730983411', 'rekha gupta', 'business', '25000-50000', '2months', 'dscnscjs sanasjnsnslnx', 1, 'new', '2026-02-25 18:41:33', '2026-02-25 18:41:33'),
(3, 'Test User 194411', 'Test User 194411', 'test1772045051@example.com', NULL, NULL, NULL, NULL, NULL, 'This is a test message at 2026-02-25 19:44:11', 0, 'read', '2026-02-25 18:44:11', '2026-02-26 07:22:28'),
(4, 'Test User 194426', 'Test User 194426', 'test1772045066@example.com', NULL, NULL, NULL, NULL, NULL, 'This is a test message at 2026-02-25 19:44:26', 0, 'new', '2026-02-25 18:44:26', '2026-02-25 18:44:26'),
(5, 'Test User 194428', 'Test User 194428', 'test1772045068@example.com', NULL, NULL, NULL, NULL, NULL, 'This is a test message at 2026-02-25 19:44:28', 0, 'new', '2026-02-25 18:44:28', '2026-02-25 18:44:28'),
(6, 'Test User 194429', 'Test User 194429', 'test1772045069@example.com', NULL, NULL, NULL, NULL, NULL, 'This is a test message at 2026-02-25 19:44:29', 0, 'new', '2026-02-25 18:44:29', '2026-02-25 18:44:29'),
(7, 'Test User 194430', 'Test User 194430', 'test1772045070@example.com', NULL, NULL, NULL, NULL, NULL, 'This is a test message at 2026-02-25 19:44:30', 0, 'new', '2026-02-25 18:44:30', '2026-02-25 18:44:30'),
(8, 'Test User 194431', 'Test User 194431', 'test1772045071@example.com', NULL, NULL, NULL, NULL, NULL, 'This is a test message at 2026-02-25 19:44:31', 0, 'new', '2026-02-25 18:44:31', '2026-02-25 18:44:31'),
(9, 'Test User 194432', 'Test User 194432', 'test1772045072@example.com', NULL, NULL, NULL, NULL, NULL, 'This is a test message at 2026-02-25 19:44:32', 0, 'new', '2026-02-25 18:44:32', '2026-02-25 18:44:32'),
(10, 'Test User 194433', 'Test User 194433', 'test1772045073@example.com', NULL, NULL, NULL, NULL, NULL, 'This is a test message at 2026-02-25 19:44:33', 0, 'new', '2026-02-25 18:44:33', '2026-02-25 18:44:33'),
(11, 'Test User 194434', 'Test User 194434', 'test1772045074@example.com', NULL, NULL, NULL, NULL, NULL, 'This is a test message at 2026-02-25 19:44:34', 0, 'read', '2026-02-25 18:44:34', '2026-02-26 07:22:38'),
(18, 'Rekha', 'Gupta', 'grekhagupta4067@gmail.com', '+919730983411', 'Gupta', 'business', '10000-25000', '6months', 'bvvjhh,j h,jhjh  jgbmn gnmbgbb', 1, 'read', '2026-02-26 06:25:58', '2026-02-26 07:22:35'),
(19, 'Rekha', 'Gupta', 'grekhagupta4067@gmail.com', '+919730983411', 'Gupta', 'business', '1000-5000', '2months', 'cdyufg wdg ysdw  ihddw ddsd', 1, 'read', '2026-02-26 07:20:46', '2026-02-26 07:22:33'),
(20, 'Rekha', 'Gupta', 'grekhagupta4067@gmail.com', '+919730983411', 'Gupta', 'business', '1000-5000', '2months', 'cdyufg wdg ysdw  ihddw ddsd', 1, 'new', '2026-02-26 07:26:36', '2026-02-26 07:26:36'),
(21, 'huhusjd', 'dskeked', 'gyanshug658@gmail.com', '+918087344923', 'gyanshu', 'portfolio', '50000+', '3months', 'gyanshus sshsus', 1, 'new', '2026-02-26 08:17:13', '2026-02-26 08:17:13'),
(22, 'Rekha', 'Gupta', 'guptasunilkummar@gmail.com', '09730983411', 'gyanshu', 'ecommerce', '1000-5000', '3months', 'rfhndsjfnesr fohfwserf', 1, 'new', '2026-03-06 11:13:36', '2026-03-06 11:13:36');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_users`
--
ALTER TABLE `admin_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_created_at` (`created_at`),
  ADD KEY `idx_status` (`status`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_users`
--
ALTER TABLE `admin_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;
--
-- Database: `mohitshop`
--
CREATE DATABASE IF NOT EXISTS `mohitshop` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `mohitshop`;

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `size` varchar(50) DEFAULT NULL,
  `color` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`id`, `user_id`, `product_id`, `quantity`, `size`, `color`, `created_at`, `updated_at`) VALUES
(11, 2, 4, 1, 'M', '', '2026-03-02 18:30:51', '2026-03-02 18:30:51'),
(12, 1, 1, 3, '', '', '2026-03-03 06:26:00', '2026-03-06 11:06:11'),
(13, 1, 2, 1, '', '', '2026-03-03 06:26:02', '2026-03-03 06:26:02'),
(14, 1, 3, 2, '', '', '2026-03-03 06:26:04', '2026-03-06 10:59:23');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `description`, `created_at`) VALUES
(1, 'T-Shirts', 'Comfortable and stylish t-shirts for all occasions', '2026-03-01 09:14:08'),
(2, 'Shirts', 'Formal and casual shirts for men and women', '2026-03-01 09:14:08'),
(3, 'Jeans', 'Denim jeans in various styles and fits', '2026-03-01 09:14:08'),
(4, 'Dresses', 'Beautiful dresses for women', '2026-03-01 09:14:08'),
(5, 'Jackets', 'Stylish jackets and coats', '2026-03-01 09:14:08'),
(6, 'Accessories', 'Fashion accessories including bags, belts, and more', '2026-03-01 09:14:08');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `order_number` varchar(50) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `status` enum('pending','processing','shipped','delivered','cancelled') DEFAULT 'pending',
  `payment_status` enum('pending','paid','failed','refunded') DEFAULT 'pending',
  `payment_method` varchar(50) DEFAULT NULL,
  `shipping_address` text DEFAULT NULL,
  `billing_address` text DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `order_number`, `total_amount`, `status`, `payment_status`, `payment_method`, `shipping_address`, `billing_address`, `notes`, `created_at`, `updated_at`) VALUES
(1, 2, 'ORD202603023938', 788.26, 'pending', 'paid', 'cod', 'golden palace alkapuri naleshwar mandir', 'golden palace alkapuri naleshwar mandir', NULL, '2026-03-02 18:26:02', '2026-03-02 18:26:02'),
(2, 4, 'ORD202603035898', 755.82, 'pending', 'paid', 'cod', 'golden palace alkapuri naleshwar mandir', 'golden palace alkapuri naleshwar mandir', NULL, '2026-03-03 07:09:18', '2026-03-03 07:09:18'),
(3, 4, 'ORD202603033609', 118.77, 'pending', 'paid', 'cod', 'golden palace alkapuri naleshwar mandir', 'golden palace alkapuri naleshwar mandir', NULL, '2026-03-03 07:10:48', '2026-03-03 07:10:48'),
(4, 4, 'ORD202603038398', 172.76, 'cancelled', 'refunded', 'cod', 'golden palace alkapuri naleshwar mandir', 'golden palace alkapuri naleshwar mandir', NULL, '2026-03-03 07:12:28', '2026-03-03 07:14:27'),
(5, 4, 'ORD202603035211', 64.78, 'cancelled', 'refunded', 'cod', 'golden palace alkapuri naleshwar mandir', 'golden palace alkapuri naleshwar mandir', NULL, '2026-03-03 07:13:57', '2026-03-03 07:14:22'),
(6, 5, 'ORD202603043743', 572.30, 'cancelled', 'refunded', 'cod', 'golden palace alkapuri naleshwar mandir', 'golden palace alkapuri naleshwar mandir', NULL, '2026-03-04 09:38:07', '2026-03-04 09:38:42'),
(7, 6, 'ORD202603065673', 615.43, 'pending', 'paid', 'cod', 'kerjnsf.f', 'kerjnsf.f', NULL, '2026-03-06 11:48:10', '2026-03-06 11:48:10'),
(8, 6, 'ORD202603066480', 572.31, 'pending', 'paid', 'cod', 'kerjnsf.f', 'kerjnsf.f', NULL, '2026-03-06 11:50:59', '2026-03-06 11:50:59'),
(9, 7, 'ORD202603065338', 1063.70, 'pending', 'paid', 'cod', 'husdwdnw sd ww', 'husdwdnw sd ww', NULL, '2026-03-06 11:54:14', '2026-03-06 11:54:14'),
(10, 8, 'ORD202603060561', 572.27, 'pending', 'paid', 'cod', 'djilehdcsdz.hf sehf', 'djilehdcsdz.hf sehf', NULL, '2026-03-06 12:00:28', '2026-03-06 12:00:28');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `size` varchar(50) DEFAULT NULL,
  `color` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `price`, `size`, `color`, `created_at`) VALUES
(1, 1, 2, 4, 49.99, '', '', '2026-03-02 18:26:02'),
(2, 1, 4, 2, 129.99, '', '', '2026-03-02 18:26:02'),
(3, 1, 6, 1, 29.99, '', '', '2026-03-02 18:26:02'),
(4, 1, 1, 2, 19.99, '', '', '2026-03-02 18:26:02'),
(5, 1, 2, 4, 49.99, '34', 'Black', '2026-03-02 18:26:02'),
(6, 2, 1, 12, 19.99, '', '', '2026-03-03 07:09:18'),
(7, 2, 4, 3, 129.99, '', '', '2026-03-03 07:09:18'),
(8, 2, 5, 2, 34.99, '', '', '2026-03-03 07:09:18'),
(9, 3, 2, 1, 49.99, '', '', '2026-03-03 07:10:48'),
(10, 3, 1, 1, 19.99, '', '', '2026-03-03 07:10:48'),
(11, 3, 3, 1, 39.99, '', '', '2026-03-03 07:10:48'),
(12, 4, 3, 4, 39.99, '', '', '2026-03-03 07:12:28'),
(13, 5, 6, 2, 29.99, '', '', '2026-03-03 07:13:57'),
(14, 6, 1, 2, 19.99, '', '', '2026-03-04 09:38:07'),
(15, 6, 2, 3, 49.99, '', '', '2026-03-04 09:38:07'),
(16, 6, 3, 2, 39.99, '', '', '2026-03-04 09:38:07'),
(17, 6, 4, 2, 129.99, '', '', '2026-03-04 09:38:07'),
(18, 7, 3, 9, 39.99, '', '', '2026-03-06 11:48:10'),
(19, 7, 6, 7, 29.99, '', '', '2026-03-06 11:48:10'),
(20, 8, 2, 3, 49.99, '', '', '2026-03-06 11:50:59'),
(21, 8, 3, 3, 39.99, '', '', '2026-03-06 11:50:59'),
(22, 8, 4, 2, 129.99, '', '', '2026-03-06 11:50:59'),
(23, 9, 3, 1, 39.99, '', '', '2026-03-06 11:54:14'),
(24, 9, 4, 3, 129.99, '', '', '2026-03-06 11:54:14'),
(25, 9, 5, 1, 34.99, '', '', '2026-03-06 11:54:14'),
(26, 9, 4, 4, 129.99, 'L', 'Brown', '2026-03-06 11:54:14'),
(27, 10, 2, 5, 49.99, '', '', '2026-03-06 12:00:28'),
(28, 10, 3, 7, 39.99, 'L', '', '2026-03-06 12:00:28');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `stock_quantity` int(11) DEFAULT 0,
  `size` varchar(50) DEFAULT NULL,
  `color` varchar(50) DEFAULT NULL,
  `material` varchar(100) DEFAULT NULL,
  `brand` varchar(100) DEFAULT NULL,
  `gender` enum('men','women','unisex') DEFAULT 'unisex',
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `description`, `price`, `category_id`, `image_url`, `stock_quantity`, `size`, `color`, `material`, `brand`, `gender`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Classic Cotton T-Shirt', 'Comfortable 100% cotton t-shirt perfect for everyday wear', 19.99, 1, 'images/tshirt1.jpg', 85, 'M,L,XL', 'White,Black,Blue', 'Cotton', 'FashionBrand', 'unisex', 0, '2026-03-01 09:14:08', '2026-03-06 11:22:26'),
(2, 'Slim Fit Jeans', 'Modern slim fit jeans with stretch comfort', 49.99, 3, 'images/jeans1.jpg', 33, '28,30,32,34', 'Blue,Black', 'Denim', 'DenimCo', 'men', 1, '2026-03-01 09:14:08', '2026-03-06 12:00:28'),
(3, 'Summer Dress', 'Light and breezy summer dress', 39.99, 4, 'images/dress1.jpg', 9, 'S,M,L', 'Floral,White', 'Cotton', 'DressUp', 'women', 1, '2026-03-01 09:14:08', '2026-03-06 12:00:28'),
(4, 'Leather Jacket', 'Genuine leather jacket with zip closure', 129.99, 5, 'images/jacket1.jpg', 6, 'S,M,L,XL', 'Black,Brown', 'Leather', 'LeatherWorks', 'unisex', 1, '2026-03-01 09:14:08', '2026-03-06 11:54:14'),
(5, 'Formal Shirt', 'Classic formal shirt for business meetings', 34.99, 2, 'images/shirt1.jpg', 37, 'S,M,L,XL', 'White,Light Blue', 'Cotton', 'FormalWear', 'men', 1, '2026-03-01 09:14:08', '2026-03-06 11:54:14'),
(6, 'Canvas Backpack', 'Durable canvas backpack with multiple compartments', 29.99, 6, 'images/bag1.jpg', 17, 'One Size', 'Khaki,Black', 'Canvas', 'BagBrand', 'unisex', 1, '2026-03-01 09:14:08', '2026-03-06 11:48:10');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `state` varchar(50) DEFAULT NULL,
  `postal_code` varchar(20) DEFAULT NULL,
  `country` varchar(50) DEFAULT NULL,
  `role` enum('customer','admin') DEFAULT 'customer',
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `first_name`, `last_name`, `email`, `password`, `phone`, `address`, `city`, `state`, `postal_code`, `country`, `role`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'User', 'admin@mohitshop.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, NULL, NULL, NULL, NULL, NULL, 'admin', 1, '2026-03-01 09:14:08', '2026-03-01 09:14:08'),
(2, 'Rekha', 'Gupta', 'grekhagupta4067@gmail.com', '$2y$10$y42xZ4FNDuVQk/uTvE39IuCTj.RnQNkhiEuD81ixMhHUNtZyYsrJC', '+919730983411', 'golden palace alkapuri naleshwar mandir', 'mumbai', 'virar', '401209', 'india', 'customer', 1, '2026-03-02 18:16:39', '2026-03-02 18:16:39'),
(3, 'Rekha', 'Gupta', 'gyanshug658@gmail.com', '$2y$10$MBV2DJBSm8OYdFRb9XHdG.yvTNEDpnLAXtIiwk.RAdXgCotoiK32y', '09730983411', 'golden palace alkapuri naleshwar mandir', 'mumbai', 'virar', '401209', 'India', 'customer', 1, '2026-03-02 19:02:28', '2026-03-02 19:02:28'),
(4, 'Rekha', 'Gupta', 'gyanshug32@gmail.com', '$2y$10$50fuhAeRTTtC4OLzXRKtA.tTBU5a6aYSjTd55HId5fHlqkCBE/Urm', '09730983411', 'golden palace alkapuri naleshwar mandir', 'mumbai', 'virar', '401209', 'India', 'customer', 1, '2026-03-03 07:07:36', '2026-03-03 07:07:36'),
(5, 'Raju', 'Gupta', 'guptasunilkummar@gmail.com', '$2y$10$rD1N3K3ibqZLTUvn8eVWjeJ5vD1oQy0CaFTRNVH8MPimveoYkgnfq', '09730983411', 'golden palace alkapuri naleshwar mandir', 'mumbai', 'virar', '401209', 'India', 'customer', 1, '2026-03-04 09:23:15', '2026-03-04 09:26:51'),
(6, 'gysdhnsdns', 'Gupta', 'pitrajbhar9@gmail.com', '$2y$10$vpumvlwcKCSrGdYqOLAld.9xJHFmTs0rmQ6puuEPuMtTzyUN/D3XO', '09730983411', 'kerjnsf.f', 'mumbai', 'virar', '401209', 'India', 'customer', 1, '2026-03-06 11:45:45', '2026-03-06 11:47:05'),
(7, 'Rekha', 'Gupta', 'samrapitrajbhar9@gmail.com', '$2y$10$Xus707YnZbOn/2lZkBQT0.jQS.EDSmTW.sy2MLoL.o1c2AZN9F5LK', '2535458246', 'husdwdnw sd ww', 'mumbai', 'virar', '401209', 'India', 'customer', 1, '2026-03-06 11:53:10', '2026-03-06 11:53:10'),
(8, 'Rekha', 'Gupta', 'amrapitrajbhar9@gmail.com', '$2y$10$ay7cMrKOFOTNXeEKk3YrHObgwv/U0UP5GQynZkReuY3O4n1YIH2Gy', '2535458246', 'djilehdcsdz.hf sehf', 'mumbai', 'virar', '401209', 'India', 'customer', 1, '2026-03-06 11:59:15', '2026-03-06 11:59:15');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_cart_item` (`user_id`,`product_id`,`size`,`color`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_number` (`order_number`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);
--
-- Database: `phpmyadmin`
--
CREATE DATABASE IF NOT EXISTS `phpmyadmin` DEFAULT CHARACTER SET utf8 COLLATE utf8_bin;
USE `phpmyadmin`;

-- --------------------------------------------------------

--
-- Table structure for table `pma__bookmark`
--

CREATE TABLE `pma__bookmark` (
  `id` int(10) UNSIGNED NOT NULL,
  `dbase` varchar(255) NOT NULL DEFAULT '',
  `user` varchar(255) NOT NULL DEFAULT '',
  `label` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `query` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Bookmarks';

-- --------------------------------------------------------

--
-- Table structure for table `pma__central_columns`
--

CREATE TABLE `pma__central_columns` (
  `db_name` varchar(64) NOT NULL,
  `col_name` varchar(64) NOT NULL,
  `col_type` varchar(64) NOT NULL,
  `col_length` text DEFAULT NULL,
  `col_collation` varchar(64) NOT NULL,
  `col_isNull` tinyint(1) NOT NULL,
  `col_extra` varchar(255) DEFAULT '',
  `col_default` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Central list of columns';

-- --------------------------------------------------------

--
-- Table structure for table `pma__column_info`
--

CREATE TABLE `pma__column_info` (
  `id` int(5) UNSIGNED NOT NULL,
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `column_name` varchar(64) NOT NULL DEFAULT '',
  `comment` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `mimetype` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `transformation` varchar(255) NOT NULL DEFAULT '',
  `transformation_options` varchar(255) NOT NULL DEFAULT '',
  `input_transformation` varchar(255) NOT NULL DEFAULT '',
  `input_transformation_options` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Column information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__designer_settings`
--

CREATE TABLE `pma__designer_settings` (
  `username` varchar(64) NOT NULL,
  `settings_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Settings related to Designer';

-- --------------------------------------------------------

--
-- Table structure for table `pma__export_templates`
--

CREATE TABLE `pma__export_templates` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL,
  `export_type` varchar(10) NOT NULL,
  `template_name` varchar(64) NOT NULL,
  `template_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved export templates';

-- --------------------------------------------------------

--
-- Table structure for table `pma__favorite`
--

CREATE TABLE `pma__favorite` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Favorite tables';

-- --------------------------------------------------------

--
-- Table structure for table `pma__history`
--

CREATE TABLE `pma__history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db` varchar(64) NOT NULL DEFAULT '',
  `table` varchar(64) NOT NULL DEFAULT '',
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp(),
  `sqlquery` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='SQL history for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__navigationhiding`
--

CREATE TABLE `pma__navigationhiding` (
  `username` varchar(64) NOT NULL,
  `item_name` varchar(64) NOT NULL,
  `item_type` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Hidden items of navigation tree';

-- --------------------------------------------------------

--
-- Table structure for table `pma__pdf_pages`
--

CREATE TABLE `pma__pdf_pages` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `page_nr` int(10) UNSIGNED NOT NULL,
  `page_descr` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='PDF relation pages for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__recent`
--

CREATE TABLE `pma__recent` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Recently accessed tables';

-- --------------------------------------------------------

--
-- Table structure for table `pma__relation`
--

CREATE TABLE `pma__relation` (
  `master_db` varchar(64) NOT NULL DEFAULT '',
  `master_table` varchar(64) NOT NULL DEFAULT '',
  `master_field` varchar(64) NOT NULL DEFAULT '',
  `foreign_db` varchar(64) NOT NULL DEFAULT '',
  `foreign_table` varchar(64) NOT NULL DEFAULT '',
  `foreign_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Relation table';

-- --------------------------------------------------------

--
-- Table structure for table `pma__savedsearches`
--

CREATE TABLE `pma__savedsearches` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `search_name` varchar(64) NOT NULL DEFAULT '',
  `search_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved searches';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_coords`
--

CREATE TABLE `pma__table_coords` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `pdf_page_number` int(11) NOT NULL DEFAULT 0,
  `x` float UNSIGNED NOT NULL DEFAULT 0,
  `y` float UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table coordinates for phpMyAdmin PDF output';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_info`
--

CREATE TABLE `pma__table_info` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `display_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_uiprefs`
--

CREATE TABLE `pma__table_uiprefs` (
  `username` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `prefs` text NOT NULL,
  `last_update` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Tables'' UI preferences';

-- --------------------------------------------------------

--
-- Table structure for table `pma__tracking`
--

CREATE TABLE `pma__tracking` (
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `version` int(10) UNSIGNED NOT NULL,
  `date_created` datetime NOT NULL,
  `date_updated` datetime NOT NULL,
  `schema_snapshot` text NOT NULL,
  `schema_sql` text DEFAULT NULL,
  `data_sql` longtext DEFAULT NULL,
  `tracking` set('UPDATE','REPLACE','INSERT','DELETE','TRUNCATE','CREATE DATABASE','ALTER DATABASE','DROP DATABASE','CREATE TABLE','ALTER TABLE','RENAME TABLE','DROP TABLE','CREATE INDEX','DROP INDEX','CREATE VIEW','ALTER VIEW','DROP VIEW') DEFAULT NULL,
  `tracking_active` int(1) UNSIGNED NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Database changes tracking for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__userconfig`
--

CREATE TABLE `pma__userconfig` (
  `username` varchar(64) NOT NULL,
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `config_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User preferences storage for phpMyAdmin';

--
-- Dumping data for table `pma__userconfig`
--

INSERT INTO `pma__userconfig` (`username`, `timevalue`, `config_data`) VALUES
('root', '2026-03-24 17:25:21', '{\"Console\\/Mode\":\"collapse\"}');

-- --------------------------------------------------------

--
-- Table structure for table `pma__usergroups`
--

CREATE TABLE `pma__usergroups` (
  `usergroup` varchar(64) NOT NULL,
  `tab` varchar(64) NOT NULL,
  `allowed` enum('Y','N') NOT NULL DEFAULT 'N'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User groups with configured menu items';

-- --------------------------------------------------------

--
-- Table structure for table `pma__users`
--

CREATE TABLE `pma__users` (
  `username` varchar(64) NOT NULL,
  `usergroup` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Users and their assignments to user groups';

--
-- Indexes for dumped tables
--

--
-- Indexes for table `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pma__central_columns`
--
ALTER TABLE `pma__central_columns`
  ADD PRIMARY KEY (`db_name`,`col_name`);

--
-- Indexes for table `pma__column_info`
--
ALTER TABLE `pma__column_info`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `db_name` (`db_name`,`table_name`,`column_name`);

--
-- Indexes for table `pma__designer_settings`
--
ALTER TABLE `pma__designer_settings`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_user_type_template` (`username`,`export_type`,`template_name`);

--
-- Indexes for table `pma__favorite`
--
ALTER TABLE `pma__favorite`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__history`
--
ALTER TABLE `pma__history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `username` (`username`,`db`,`table`,`timevalue`);

--
-- Indexes for table `pma__navigationhiding`
--
ALTER TABLE `pma__navigationhiding`
  ADD PRIMARY KEY (`username`,`item_name`,`item_type`,`db_name`,`table_name`);

--
-- Indexes for table `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  ADD PRIMARY KEY (`page_nr`),
  ADD KEY `db_name` (`db_name`);

--
-- Indexes for table `pma__recent`
--
ALTER TABLE `pma__recent`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__relation`
--
ALTER TABLE `pma__relation`
  ADD PRIMARY KEY (`master_db`,`master_table`,`master_field`),
  ADD KEY `foreign_field` (`foreign_db`,`foreign_table`);

--
-- Indexes for table `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_savedsearches_username_dbname` (`username`,`db_name`,`search_name`);

--
-- Indexes for table `pma__table_coords`
--
ALTER TABLE `pma__table_coords`
  ADD PRIMARY KEY (`db_name`,`table_name`,`pdf_page_number`);

--
-- Indexes for table `pma__table_info`
--
ALTER TABLE `pma__table_info`
  ADD PRIMARY KEY (`db_name`,`table_name`);

--
-- Indexes for table `pma__table_uiprefs`
--
ALTER TABLE `pma__table_uiprefs`
  ADD PRIMARY KEY (`username`,`db_name`,`table_name`);

--
-- Indexes for table `pma__tracking`
--
ALTER TABLE `pma__tracking`
  ADD PRIMARY KEY (`db_name`,`table_name`,`version`);

--
-- Indexes for table `pma__userconfig`
--
ALTER TABLE `pma__userconfig`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__usergroups`
--
ALTER TABLE `pma__usergroups`
  ADD PRIMARY KEY (`usergroup`,`tab`,`allowed`);

--
-- Indexes for table `pma__users`
--
ALTER TABLE `pma__users`
  ADD PRIMARY KEY (`username`,`usergroup`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__column_info`
--
ALTER TABLE `pma__column_info`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__history`
--
ALTER TABLE `pma__history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  MODIFY `page_nr` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;
--
-- Database: `test`
--
CREATE DATABASE IF NOT EXISTS `test` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `test`;
--
-- Database: `zainab_dress_house`
--
CREATE DATABASE IF NOT EXISTS `zainab_dress_house` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `zainab_dress_house`;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `created_at`) VALUES
(1, 'Sarees', '2026-03-19 17:10:49'),
(2, 'Salwar Kameez', '2026-03-19 17:10:49'),
(3, 'Lehengas', '2026-03-19 17:10:49'),
(4, 'Western Wear', '2026-03-19 17:10:49');

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `id` int(11) NOT NULL,
  `code` varchar(20) NOT NULL,
  `discount_percent` int(11) NOT NULL,
  `expiry_date` date NOT NULL,
  `min_order` decimal(10,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `coupons`
--

INSERT INTO `coupons` (`id`, `code`, `discount_percent`, `expiry_date`, `min_order`, `created_at`) VALUES
(1, 'FGHJK123', 4, '2026-05-04', 1540.00, '2026-03-20 06:43:25');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `coupon_id` int(11) DEFAULT NULL,
  `status` enum('pending','completed','cancelled') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `size` varchar(20) DEFAULT NULL,
  `color` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `sizes` varchar(100) DEFAULT NULL,
  `colors` varchar(100) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `is_featured` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `stock` int(11) DEFAULT 10
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `description`, `price`, `category_id`, `sizes`, `colors`, `image`, `is_featured`, `created_at`, `stock`) VALUES
(1, 'gyanshu', 'wregdrhncn gfmj', 152.00, 3, 'M', '', '1773942506_69bc36ea0a733.jpg', 1, '2026-03-19 17:48:26', 10),
(2, 'Classic T-Shirt', 'sdcvx faces ﻿namaste', 1222.00, 1, 'S', 'red', '1773988954_69bcec5a7bf6e.jpeg', 1, '2026-03-20 06:41:55', 10);

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` int(11) NOT NULL,
  `setting_key` varchar(50) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `setting_key`, `setting_value`, `updated_at`) VALUES
(1, 'site_name', 'Zainab Dress House', '2026-03-20 06:21:24'),
(2, 'site_email', 'contact@zdh.com', '2026-03-20 06:21:24'),
(3, 'maintenance_mode', '0', '2026-03-20 06:21:24'),
(4, 'currency_symbol', '$', '2026-03-20 06:21:24'),
(5, 'tax_rate', '5', '2026-03-20 06:21:24'),
(6, 'shipping_fee', '10', '2026-03-20 06:21:24');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','user') DEFAULT 'user',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `role`, `created_at`) VALUES
(1, 'admin', 'admin@zdh.com', '$2y$10$arE4BCvB6ckjDcmAXiFvH.4H/pnf0bzNQzmFnNBUOTwTPzyndIAtO', 'admin', '2026-03-19 17:10:49'),
(2, 'Gyanshu!@123', 'grekhagupta4067@gmail.com', '$2y$10$KcgbLq90IoiRuTXLQEhEpuktYHlU1yOl8yfOnbs34EeAV1iGqX9eS', 'user', '2026-03-19 17:16:54'),
(5, 'zainab_master', 'master@zainab.com', '$2y$10$rxxiChYIKAXMMY.IALQVtOtgi2FldZWk1h5HHXWjehO2mU6h6XPQi', 'admin', '2026-03-19 17:45:21');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `coupon_id` (`coupon_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `setting_key` (`setting_key`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`coupon_id`) REFERENCES `coupons` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
