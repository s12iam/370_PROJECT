-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 07, 2025 at 04:27 PM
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
-- Database: `night_bites`
--

-- --------------------------------------------------------

--
-- Table structure for table `addresses`
--

CREATE TABLE `addresses` (
  `address_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `address_type` enum('home','work','other') DEFAULT 'home',
  `street_address` varchar(255) NOT NULL,
  `city` varchar(50) NOT NULL,
  `state` varchar(50) NOT NULL,
  `zip_code` varchar(10) NOT NULL,
  `landmark` varchar(100) DEFAULT NULL,
  `is_default` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `addresses`
--

INSERT INTO `addresses` (`address_id`, `user_id`, `address_type`, `street_address`, `city`, `state`, `zip_code`, `landmark`, `is_default`) VALUES
(1, 1, 'home', 'House 12, Dhanmondi 5', 'Dhaka', 'Dhaka', '1209', NULL, 1),
(2, 2, 'home', 'Lake View Road, Agrabad', 'Chattogram', 'Chattogram', '4000', NULL, 1),
(3, 3, 'work', 'Sector 10, Uttara', 'Dhaka', 'Dhaka', '1230', NULL, 0),
(4, 4, 'home', 'Kazir Dewri', 'Chattogram', 'Chattogram', '4001', NULL, 1),
(5, 5, 'home', 'Sonadanga, Khulna', 'Khulna', 'Khulna', '9100', NULL, 1),
(6, 6, 'other', 'Mirpur 10, Pallabi', 'Dhaka', 'Dhaka', '1216', NULL, 0),
(7, 7, 'home', 'Sylhet Sadar', 'Sylhet', 'Sylhet', '3100', NULL, 1),
(8, 8, 'work', 'Rajshahi University Gate', 'Rajshahi', 'Rajshahi', '6000', NULL, 0);

-- --------------------------------------------------------

--
-- Table structure for table `admin_users`
--

CREATE TABLE `admin_users` (
  `admin_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `role` enum('super_admin','admin','manager') DEFAULT 'admin',
  `permissions` text DEFAULT NULL,
  `last_login` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `admin_users`
--

INSERT INTO `admin_users` (`admin_id`, `username`, `email`, `password`, `full_name`, `role`, `permissions`, `last_login`, `created_at`, `is_active`) VALUES
(1, 'admin1', 'admin1@nightbites.com', 'e00cf25ad42683b3df678c61f42c6bda', 'Super Admin Dhaka', 'super_admin', NULL, '2025-09-07 13:22:43', '2025-09-06 10:51:57', 1),
(2, 'admin2', 'admin2@nightbites.com', 'c84258e9c39059a89ab77d846ddab909', 'Admin Chattogram', 'admin', NULL, '2025-09-06 10:51:57', '2025-09-06 10:51:57', 1),
(3, 'manager1', 'manager1@nightbites.com', 'c240642ddef994358c96da82c0361a58', 'Manager Rajshahi', 'manager', NULL, '2025-09-06 10:51:57', '2025-09-06 10:51:57', 1),
(4, 'manager2', 'manager2@nightbites.com', '8df5127cd164b5bc2d2b78410a7eea0c', 'Manager Sylhet', 'manager', NULL, '2025-09-06 10:51:57', '2025-09-06 10:51:57', 1),
(5, 'admin3', 'admin3@nightbites.com', '32cacb2f994f6b42183a1300d9a3e8d6', 'Admin Khulna', 'admin', NULL, '2025-09-06 10:51:57', '2025-09-06 10:51:57', 1),
(6, 'admin4', 'admin4@nightbites.com', 'fc1ebc848e31e0a68e868432225e3c82', 'Admin Barishal', 'admin', NULL, '2025-09-06 10:51:57', '2025-09-06 10:51:57', 1),
(7, 'admin5', 'admin5@nightbites.com', '26a91342190d515231d7238b0c5438e1', 'Admin Rangpur', 'admin', NULL, '2025-09-06 10:51:57', '2025-09-06 10:51:57', 1),
(8, 'admin6', 'admin6@nightbites.com', 'c6b853d6a7cc7ec49172937f68f446c8', 'Admin Mymensingh', 'admin', NULL, '2025-09-06 10:51:57', '2025-09-06 10:51:57', 1);

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `sort_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`, `description`, `image_url`, `is_active`, `sort_order`) VALUES
(1, 'Burgers', 'Late night burgers', NULL, 1, 0),
(2, 'Pizza', 'Deshi style pizzas', NULL, 1, 0),
(3, 'Biriyani', 'Authentic Bangladeshi biriyani', NULL, 1, 0),
(4, 'Snacks', 'Street food delights', NULL, 1, 0),
(5, 'Beverages', 'Tea, coffee, soft drinks', NULL, 1, 0),
(6, 'Desserts', 'Mishti, cakes, ice creams', NULL, 1, 0),
(7, 'Paratha & Rolls', 'Rolls, kebabs, parathas', NULL, 1, 0),
(8, 'Rice & Curry', 'Rice with curry combos', NULL, 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `coupon_id` int(11) NOT NULL,
  `coupon_code` varchar(20) NOT NULL,
  `description` varchar(100) DEFAULT NULL,
  `discount_type` enum('percentage','fixed') NOT NULL,
  `discount_value` decimal(10,2) NOT NULL,
  `min_order_amount` decimal(10,2) DEFAULT 0.00,
  `max_discount_amount` decimal(10,2) DEFAULT NULL,
  `usage_limit` int(11) DEFAULT NULL,
  `used_count` int(11) DEFAULT 0,
  `valid_from` datetime NOT NULL,
  `valid_until` datetime NOT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `night_only` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `coupons`
--

INSERT INTO `coupons` (`coupon_id`, `coupon_code`, `description`, `discount_type`, `discount_value`, `min_order_amount`, `max_discount_amount`, `usage_limit`, `used_count`, `valid_from`, `valid_until`, `is_active`, `night_only`) VALUES
(1, 'NIGHT20BD', '20% off night orders', 'percentage', 20.00, 500.00, NULL, NULL, 0, '2025-01-01 00:00:00', '2025-12-31 00:00:00', 1, 1),
(2, 'BD50', '?50 off', 'fixed', 50.00, 400.00, NULL, NULL, 0, '2025-01-01 00:00:00', '2025-12-31 00:00:00', 1, 1),
(3, 'BIRYANI10', '10% off biryani', 'percentage', 10.00, 300.00, NULL, NULL, 0, '2025-01-01 00:00:00', '2025-12-31 00:00:00', 1, 1),
(4, 'BURGER15', '15% off burgers', 'percentage', 15.00, 250.00, NULL, NULL, 0, '2025-01-01 00:00:00', '2025-12-31 00:00:00', 1, 1),
(5, 'CHA5', '?5 off cha', 'fixed', 5.00, 50.00, NULL, NULL, 0, '2025-01-01 00:00:00', '2025-12-31 00:00:00', 1, 1),
(6, 'ROLL20', '20% off rolls', 'percentage', 20.00, 200.00, NULL, NULL, 0, '2025-01-01 00:00:00', '2025-12-31 00:00:00', 1, 1),
(7, 'PIZZA30', '30% off pizzas', 'percentage', 30.00, 600.00, NULL, NULL, 0, '2025-01-01 00:00:00', '2025-12-31 00:00:00', 1, 1),
(8, 'BBQ100', '?100 off BBQ', 'fixed', 100.00, 700.00, NULL, NULL, 0, '2025-01-01 00:00:00', '2025-12-31 00:00:00', 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `delivery_personnel`
--

CREATE TABLE `delivery_personnel` (
  `delivery_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `vehicle_type` enum('bike','scooter','car') NOT NULL,
  `license_number` varchar(50) DEFAULT NULL,
  `is_available` tinyint(1) DEFAULT 1,
  `current_location` varchar(255) DEFAULT NULL,
  `rating` decimal(3,2) DEFAULT 0.00,
  `total_deliveries` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `delivery_personnel`
--

INSERT INTO `delivery_personnel` (`delivery_id`, `full_name`, `phone`, `email`, `vehicle_type`, `license_number`, `is_available`, `current_location`, `rating`, `total_deliveries`, `created_at`) VALUES
(1, 'Rakib Hasan', '+8801712341001', 'rakib@delivery.com', 'bike', 'DL12345', 1, NULL, 0.00, 0, '2025-09-06 10:51:56'),
(2, 'Shuvo Rahman', '+8801912341002', 'shuvo@delivery.com', 'bike', 'DL12346', 1, NULL, 0.00, 0, '2025-09-06 10:51:56'),
(3, 'Mizanur Rahman', '+8801512341003', 'mizan@delivery.com', 'scooter', 'DL12347', 1, NULL, 0.00, 0, '2025-09-06 10:51:56'),
(4, 'Hasan Ali', '+8801812341004', 'hasan@delivery.com', 'bike', 'DL12348', 1, NULL, 0.00, 0, '2025-09-06 10:51:56'),
(5, 'Sajid Khan', '+8801312341005', 'sajid@delivery.com', 'car', 'DL12349', 1, NULL, 0.00, 0, '2025-09-06 10:51:56'),
(6, 'Tanvir Islam', '+8801412341006', 'tanvir@delivery.com', 'bike', 'DL12350', 1, NULL, 0.00, 0, '2025-09-06 10:51:56'),
(7, 'Aminul Hoque', '+8801712341007', 'aminul@delivery.com', 'bike', 'DL12351', 1, NULL, 0.00, 0, '2025-09-06 10:51:56'),
(8, 'Shamim Chowdhury', '+8801912341008', 'shamim@delivery.com', 'scooter', 'DL12352', 1, NULL, 0.00, 0, '2025-09-06 10:51:56');

-- --------------------------------------------------------

--
-- Table structure for table `ingredients`
--

CREATE TABLE `ingredients` (
  `ingredient_id` int(11) NOT NULL,
  `ingredient_name` varchar(50) NOT NULL,
  `allergen_info` varchar(100) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `ingredients`
--

INSERT INTO `ingredients` (`ingredient_id`, `ingredient_name`, `allergen_info`, `is_active`) VALUES
(1, 'Beef', 'None', 1),
(2, 'Chicken', 'None', 1),
(3, 'Cheese', 'Dairy', 1),
(4, 'Rice', 'None', 1),
(5, 'Egg', 'Egg', 1),
(6, 'Milk', 'Dairy', 1),
(7, 'Flour', 'Gluten', 1),
(8, 'Onion', 'None', 1);

-- --------------------------------------------------------

--
-- Table structure for table `menu_items`
--

CREATE TABLE `menu_items` (
  `item_id` int(11) NOT NULL,
  `restaurant_id` int(11) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `item_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `preparation_time` int(11) DEFAULT 15,
  `is_available` tinyint(1) DEFAULT 1,
  `is_night_special` tinyint(1) DEFAULT 0,
  `calories` int(11) DEFAULT NULL,
  `is_vegetarian` tinyint(1) DEFAULT 0,
  `is_vegan` tinyint(1) DEFAULT 0,
  `spice_level` enum('mild','medium','hot','extra_hot') DEFAULT 'mild',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `menu_items`
--

INSERT INTO `menu_items` (`item_id`, `restaurant_id`, `category_id`, `item_name`, `description`, `price`, `image_url`, `preparation_time`, `is_available`, `is_night_special`, `calories`, `is_vegetarian`, `is_vegan`, `spice_level`, `created_at`) VALUES
(1, 1, 1, 'Dhaka Beef Burger', 'Beef patty with spices', 350.00, NULL, 20, 1, 1, NULL, 0, 0, 'mild', '2025-09-06 10:51:55'),
(2, 1, 1, 'Chicken Cheese Burger', 'Grilled chicken with cheese', 250.00, NULL, 15, 1, 0, NULL, 0, 0, 'mild', '2025-09-06 10:51:55'),
(3, 2, 2, 'Tandoori Pizza', 'Spicy tandoori chicken pizza', 700.00, NULL, 25, 1, 1, NULL, 0, 0, 'mild', '2025-09-06 10:51:55'),
(4, 2, 2, 'Cheese Lovers Pizza', 'Loaded cheese pizza', 650.00, NULL, 20, 1, 0, NULL, 0, 0, 'mild', '2025-09-06 10:51:55'),
(5, 3, 3, 'Kacchi Biriyani', 'Authentic kacchi with beef', 320.00, NULL, 30, 1, 1, NULL, 0, 0, 'mild', '2025-09-06 10:51:55'),
(6, 3, 3, 'Tehari', 'Beef tehari Dhaka style', 220.00, NULL, 20, 1, 0, NULL, 0, 0, 'mild', '2025-09-06 10:51:55'),
(7, 4, 4, 'Fuchka', 'Crispy fuchka with tamarind water', 100.00, NULL, 10, 1, 1, NULL, 0, 0, 'mild', '2025-09-06 10:51:55'),
(8, 4, 4, 'Chotpoti', 'Street-style chotpoti', 120.00, NULL, 15, 1, 0, NULL, 0, 0, 'mild', '2025-09-06 10:51:55');

-- --------------------------------------------------------

--
-- Table structure for table `menu_item_ingredients`
--

CREATE TABLE `menu_item_ingredients` (
  `item_id` int(11) NOT NULL,
  `ingredient_id` int(11) NOT NULL,
  `quantity` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `menu_item_ingredients`
--

INSERT INTO `menu_item_ingredients` (`item_id`, `ingredient_id`, `quantity`) VALUES
(1, 1, '200g'),
(1, 3, '1 slice'),
(2, 2, '150g'),
(2, 3, '2 slices'),
(3, 2, '200g'),
(4, 3, '100g'),
(5, 1, '300g'),
(6, 1, '250g');

-- --------------------------------------------------------

--
-- Table structure for table `night_specials`
--

CREATE TABLE `night_specials` (
  `special_id` int(11) NOT NULL,
  `restaurant_id` int(11) DEFAULT NULL,
  `item_id` int(11) DEFAULT NULL,
  `special_price` decimal(10,2) NOT NULL,
  `start_time` time DEFAULT '22:00:00',
  `end_time` time DEFAULT '04:00:00',
  `valid_from` date DEFAULT NULL,
  `valid_until` date DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `night_specials`
--

INSERT INTO `night_specials` (`special_id`, `restaurant_id`, `item_id`, `special_price`, `start_time`, `end_time`, `valid_from`, `valid_until`, `is_active`) VALUES
(1, 1, 1, 300.00, '22:00:00', '04:00:00', '2025-01-01', '2025-12-31', 1),
(2, 1, 2, 200.00, '22:00:00', '04:00:00', '2025-01-01', '2025-12-31', 1),
(3, 2, 3, 600.00, '22:00:00', '04:00:00', '2025-01-01', '2025-12-31', 1),
(4, 2, 4, 550.00, '22:00:00', '04:00:00', '2025-01-01', '2025-12-31', 1),
(5, 3, 5, 280.00, '22:00:00', '04:00:00', '2025-01-01', '2025-12-31', 1),
(6, 3, 6, 180.00, '22:00:00', '04:00:00', '2025-01-01', '2025-12-31', 1),
(7, 4, 7, 80.00, '22:00:00', '04:00:00', '2025-01-01', '2025-12-31', 1),
(8, 4, 8, 100.00, '22:00:00', '04:00:00', '2025-01-01', '2025-12-31', 1);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `restaurant_id` int(11) DEFAULT NULL,
  `address_id` int(11) DEFAULT NULL,
  `order_status` enum('pending','confirmed','preparing','ready','out_for_delivery','delivered','cancelled') DEFAULT 'pending',
  `total_amount` decimal(10,2) NOT NULL,
  `delivery_fee` decimal(10,2) DEFAULT 0.00,
  `tax_amount` decimal(10,2) DEFAULT 0.00,
  `discount_amount` decimal(10,2) DEFAULT 0.00,
  `final_amount` decimal(10,2) NOT NULL,
  `payment_method` enum('cash','card','digital_wallet','online') NOT NULL,
  `payment_status` enum('pending','paid','failed','refunded') DEFAULT 'pending',
  `special_instructions` text DEFAULT NULL,
  `estimated_delivery_time` datetime DEFAULT NULL,
  `actual_delivery_time` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `user_id`, `restaurant_id`, `address_id`, `order_status`, `total_amount`, `delivery_fee`, `tax_amount`, `discount_amount`, `final_amount`, `payment_method`, `payment_status`, `special_instructions`, `estimated_delivery_time`, `actual_delivery_time`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, 'pending', 400.00, 0.00, 0.00, 0.00, 400.00, 'cash', 'pending', NULL, NULL, NULL, '2025-09-06 10:51:56', '2025-09-06 10:51:56'),
(2, 2, 2, 2, 'pending', 700.00, 0.00, 0.00, 0.00, 700.00, 'online', 'pending', NULL, NULL, NULL, '2025-09-06 10:51:56', '2025-09-06 10:51:56'),
(3, 3, 3, 3, 'pending', 350.00, 0.00, 0.00, 0.00, 350.00, 'card', 'pending', NULL, NULL, NULL, '2025-09-06 10:51:56', '2025-09-06 10:51:56'),
(4, 4, 4, 4, 'pending', 120.00, 0.00, 0.00, 0.00, 120.00, 'cash', 'pending', NULL, NULL, NULL, '2025-09-06 10:51:56', '2025-09-06 10:51:56'),
(5, 5, 5, 5, 'pending', 220.00, 0.00, 0.00, 0.00, 220.00, 'cash', 'pending', NULL, NULL, NULL, '2025-09-06 10:51:56', '2025-09-06 10:51:56'),
(6, 6, 6, 6, 'pending', 100.00, 0.00, 0.00, 0.00, 100.00, 'digital_wallet', 'pending', NULL, NULL, NULL, '2025-09-06 10:51:56', '2025-09-06 10:51:56'),
(7, 7, 7, 7, 'pending', 150.00, 0.00, 0.00, 0.00, 150.00, 'cash', 'pending', NULL, NULL, NULL, '2025-09-06 10:51:56', '2025-09-06 10:51:56'),
(8, 8, 8, 8, 'pending', 500.00, 0.00, 0.00, 0.00, 500.00, 'online', 'pending', NULL, NULL, NULL, '2025-09-06 10:51:56', '2025-09-06 10:51:56');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `order_item_id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `item_id` int(11) DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `unit_price` decimal(10,2) NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `special_requests` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`order_item_id`, `order_id`, `item_id`, `quantity`, `unit_price`, `total_price`, `special_requests`) VALUES
(1, 1, 1, 1, 350.00, 350.00, NULL),
(2, 2, 3, 1, 700.00, 700.00, NULL),
(3, 3, 5, 1, 320.00, 320.00, NULL),
(4, 4, 7, 1, 100.00, 100.00, NULL),
(5, 5, 6, 1, 220.00, 220.00, NULL),
(6, 6, 8, 1, 120.00, 120.00, NULL),
(7, 7, 2, 1, 250.00, 250.00, NULL),
(8, 8, 4, 1, 650.00, 650.00, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `order_tracking`
--

CREATE TABLE `order_tracking` (
  `tracking_id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `delivery_id` int(11) DEFAULT NULL,
  `status` enum('assigned','picked_up','in_transit','delivered') DEFAULT 'assigned',
  `location` varchar(255) DEFAULT NULL,
  `estimated_time` datetime DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `order_tracking`
--

INSERT INTO `order_tracking` (`tracking_id`, `order_id`, `delivery_id`, `status`, `location`, `estimated_time`, `notes`, `updated_at`) VALUES
(1, 1, 1, 'assigned', 'Dhanmondi', NULL, NULL, '2025-09-06 10:51:57'),
(2, 2, 2, 'picked_up', 'Banani', NULL, NULL, '2025-09-06 10:51:57'),
(3, 3, 3, 'in_transit', 'Chattogram Sadar', NULL, NULL, '2025-09-06 10:51:57'),
(4, 4, 4, 'delivered', 'Sylhet', NULL, NULL, '2025-09-06 10:51:57'),
(5, 5, 5, 'assigned', 'Rajshahi', NULL, NULL, '2025-09-06 10:51:57'),
(6, 6, 6, 'picked_up', 'Khulna', NULL, NULL, '2025-09-06 10:51:57'),
(7, 7, 7, 'in_transit', 'Barishal', NULL, NULL, '2025-09-06 10:51:57'),
(8, 8, 8, 'delivered', 'Rangpur', NULL, NULL, '2025-09-06 10:51:57');

-- --------------------------------------------------------

--
-- Table structure for table `payment_transactions`
--

CREATE TABLE `payment_transactions` (
  `transaction_id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `transaction_reference` varchar(100) DEFAULT NULL,
  `payment_method` enum('cash','card','digital_wallet','online') NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `status` enum('pending','success','failed','cancelled') DEFAULT 'pending',
  `gateway_response` text DEFAULT NULL,
  `processed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `payment_transactions`
--

INSERT INTO `payment_transactions` (`transaction_id`, `order_id`, `transaction_reference`, `payment_method`, `amount`, `status`, `gateway_response`, `processed_at`) VALUES
(1, 1, 'TXN1001', 'cash', 400.00, 'success', NULL, '2025-09-06 10:51:57'),
(2, 2, 'TXN1002', 'online', 700.00, 'success', NULL, '2025-09-06 10:51:57'),
(3, 3, 'TXN1003', 'card', 350.00, 'success', NULL, '2025-09-06 10:51:57'),
(4, 4, 'TXN1004', 'cash', 120.00, 'success', NULL, '2025-09-06 10:51:57'),
(5, 5, 'TXN1005', 'cash', 220.00, 'success', NULL, '2025-09-06 10:51:57'),
(6, 6, 'TXN1006', 'digital_wallet', 100.00, 'success', NULL, '2025-09-06 10:51:57'),
(7, 7, 'TXN1007', 'cash', 150.00, 'success', NULL, '2025-09-06 10:51:57'),
(8, 8, 'TXN1008', 'online', 500.00, 'success', NULL, '2025-09-06 10:51:57');

-- --------------------------------------------------------

--
-- Table structure for table `restaurants`
--

CREATE TABLE `restaurants` (
  `restaurant_id` int(11) NOT NULL,
  `restaurant_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` varchar(255) NOT NULL,
  `city` varchar(50) NOT NULL,
  `state` varchar(50) NOT NULL,
  `zip_code` varchar(10) NOT NULL,
  `opening_time` time DEFAULT '20:00:00',
  `closing_time` time DEFAULT '06:00:00',
  `rating` decimal(3,2) DEFAULT 0.00,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `restaurants`
--

INSERT INTO `restaurants` (`restaurant_id`, `restaurant_name`, `description`, `phone`, `email`, `address`, `city`, `state`, `zip_code`, `opening_time`, `closing_time`, `rating`, `is_active`, `created_at`) VALUES
(1, 'Burger Night BD', 'Best burgers in Dhaka', '+8801711111222', 'burger@nightbd.com', 'House 14, Dhanmondi', 'Dhaka', 'Dhaka', '1209', '20:00:00', '06:00:00', 0.00, 1, '2025-09-06 10:51:55'),
(2, 'Midnight Pizza BD', 'Pizza all night', '+8801911111222', 'pizza@nightbd.com', 'Road 12, Banani', 'Dhaka', 'Dhaka', '1213', '20:00:00', '06:00:00', 0.00, 1, '2025-09-06 10:51:55'),
(3, 'Late Night Biryani', 'Famous kacchi biryani', '+8801511111222', 'biryani@nightbd.com', 'Station Road', 'Dhaka', 'Dhaka', '4000', '20:00:00', '06:00:00', 0.00, 1, '2025-09-06 10:51:55'),
(4, 'Bahari Snacks', 'Hot fuchka & chotpoti', '+8801811111222', 'snacks@sylhet.com', 'Ambarkhana', 'Dhaka', 'Dhaka', '3100', '20:00:00', '06:00:00', 0.00, 1, '2025-09-06 10:51:55'),
(5, 'Juzz & Rolls', 'Kebab & paratha rolls', '+8801311111222', 'rolls@rajshahi.com', 'Shaheb Bazar', 'Dhaka', 'Dhaka', '6000', '20:00:00', '06:00:00', 0.00, 1, '2025-09-06 10:51:55'),
(6, 'Cafe House', 'Best tea in Khulna', '+8801411111222', 'cha@khulna.com', 'Sonadanga', 'Dhaka', 'Dhaka', '9100', '20:00:00', '06:00:00', 0.00, 1, '2025-09-06 10:51:55'),
(7, 'Waffu', 'Traditional Bangladeshi sweets', '+8801712345679', 'mishti@barishal.com', 'Sadar Road', 'Dhaka', 'Dhaka', '8200', '20:00:00', '06:00:00', 0.00, 1, '2025-09-06 10:51:55'),
(8, 'BBQ', 'Night BBQ restaurant', '+8801912345679', 'bbq@rangpur.com', 'Zilla Parishad Road', 'Dhaka', 'Dhaka', '5400', '20:00:00', '06:00:00', 0.00, 1, '2025-09-06 10:51:55');

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `review_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `restaurant_id` int(11) DEFAULT NULL,
  `order_id` int(11) DEFAULT NULL,
  `rating` int(11) DEFAULT NULL CHECK (`rating` >= 1 and `rating` <= 5),
  `review_text` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`review_id`, `user_id`, `restaurant_id`, `order_id`, `rating`, `review_text`, `created_at`) VALUES
(1, 1, 1, 1, 5, 'Amazing burger!', '2025-09-06 10:51:56'),
(2, 2, 2, 2, 4, 'Pizza was good', '2025-09-06 10:51:56'),
(3, 3, 3, 3, 5, 'Best kacchi biriyani', '2025-09-06 10:51:56'),
(4, 4, 4, 4, 4, 'Loved the fuchka', '2025-09-06 10:51:56'),
(5, 5, 5, 5, 3, 'Roll was average', '2025-09-06 10:51:56'),
(6, 6, 6, 6, 4, 'Good tea', '2025-09-06 10:51:56'),
(7, 7, 7, 7, 5, 'Mishti was delicious', '2025-09-06 10:51:56'),
(8, 8, 8, 8, 4, 'BBQ was nice', '2025-09-06 10:51:56');

-- --------------------------------------------------------

--
-- Table structure for table `shopping_cart`
--

CREATE TABLE `shopping_cart` (
  `cart_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `item_id` int(11) DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `added_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `shopping_cart`
--

INSERT INTO `shopping_cart` (`cart_id`, `user_id`, `item_id`, `quantity`, `added_at`) VALUES
(2, 2, 3, 1, '2025-09-06 10:51:56'),
(3, 3, 5, 1, '2025-09-06 10:51:56'),
(4, 4, 7, 3, '2025-09-06 10:51:56'),
(5, 5, 6, 2, '2025-09-06 10:51:56'),
(6, 6, 8, 1, '2025-09-06 10:51:56'),
(7, 7, 2, 1, '2025-09-06 10:51:56'),
(8, 8, 4, 2, '2025-09-06 10:51:56'),
(9, 1, 2, 1, '2025-09-07 14:21:08');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `email`, `password`, `full_name`, `phone`, `date_of_birth`, `created_at`, `updated_at`, `is_active`) VALUES
(1, 'rahim123', 'rahim.bd@example.com', '32250170a0dca92d53ec9624f336ca24', 'Abdur Rahim', '+8801711111111', '1995-05-12', '2025-09-06 10:51:55', '2025-09-06 10:51:55', 1),
(2, 'karim234', 'karim.bd@example.com', 'deff6aa31b45aec5682b232fc7d82928', 'Md. Karim Uddin', '+8801911111111', '1992-08-20', '2025-09-06 10:51:55', '2025-09-06 10:51:55', 1),
(3, 'sadia90', 'sadia@example.com', '50ee5183a5f65fe695b8525893db7005', 'Sadia Akter', '+8801512345678', '1998-03-15', '2025-09-06 10:51:55', '2025-09-06 10:51:55', 1),
(4, 'akash01', 'akash@example.com', '17fc6685b0d43236e9165ccf48e43101', 'Akash Hossain', '+8801812345678', '2000-11-25', '2025-09-06 10:51:55', '2025-09-06 10:51:55', 1),
(5, 'nishat77', 'nishat@example.com', 'ec97c9966fb537b91861d8798f6912d0', 'Nishat Jahan', '+8801312345678', '1996-07-10', '2025-09-06 10:51:55', '2025-09-06 10:51:55', 1),
(6, 'sohan56', 'sohan@example.com', 'fd73dbfa7bca27d4f69c774111774dac', 'Sohan Mahmud', '+8801412345678', '1994-02-05', '2025-09-06 10:51:55', '2025-09-06 10:51:55', 1),
(7, 'mim22', 'mim@example.com', '2d8ca76ff30ffd2e21076d26e193b985', 'Mim Chowdhury', '+8801712349876', '1999-09-09', '2025-09-06 10:51:55', '2025-09-06 10:51:55', 1),
(8, 'tahsin08', 'tahsin@example.com', '4ac876be34e5cb23ff7ed292d6dff43f', 'Tahsin Alam', '+8801912349876', '1993-12-18', '2025-09-06 10:51:55', '2025-09-06 10:51:55', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `addresses`
--
ALTER TABLE `addresses`
  ADD PRIMARY KEY (`address_id`),
  ADD KEY `idx_addresses_user_id` (`user_id`);

--
-- Indexes for table `admin_users`
--
ALTER TABLE `admin_users`
  ADD PRIMARY KEY (`admin_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`coupon_id`),
  ADD UNIQUE KEY `coupon_code` (`coupon_code`);

--
-- Indexes for table `delivery_personnel`
--
ALTER TABLE `delivery_personnel`
  ADD PRIMARY KEY (`delivery_id`);

--
-- Indexes for table `ingredients`
--
ALTER TABLE `ingredients`
  ADD PRIMARY KEY (`ingredient_id`);

--
-- Indexes for table `menu_items`
--
ALTER TABLE `menu_items`
  ADD PRIMARY KEY (`item_id`),
  ADD KEY `idx_menu_items_restaurant_id` (`restaurant_id`),
  ADD KEY `idx_menu_items_category_id` (`category_id`);

--
-- Indexes for table `menu_item_ingredients`
--
ALTER TABLE `menu_item_ingredients`
  ADD PRIMARY KEY (`item_id`,`ingredient_id`),
  ADD KEY `ingredient_id` (`ingredient_id`);

--
-- Indexes for table `night_specials`
--
ALTER TABLE `night_specials`
  ADD PRIMARY KEY (`special_id`),
  ADD KEY `restaurant_id` (`restaurant_id`),
  ADD KEY `item_id` (`item_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `address_id` (`address_id`),
  ADD KEY `idx_orders_user_id` (`user_id`),
  ADD KEY `idx_orders_restaurant_id` (`restaurant_id`),
  ADD KEY `idx_orders_status` (`order_status`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`order_item_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `item_id` (`item_id`);

--
-- Indexes for table `order_tracking`
--
ALTER TABLE `order_tracking`
  ADD PRIMARY KEY (`tracking_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `delivery_id` (`delivery_id`);

--
-- Indexes for table `payment_transactions`
--
ALTER TABLE `payment_transactions`
  ADD PRIMARY KEY (`transaction_id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `restaurants`
--
ALTER TABLE `restaurants`
  ADD PRIMARY KEY (`restaurant_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`review_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `idx_reviews_restaurant_id` (`restaurant_id`);

--
-- Indexes for table `shopping_cart`
--
ALTER TABLE `shopping_cart`
  ADD PRIMARY KEY (`cart_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `item_id` (`item_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `addresses`
--
ALTER TABLE `addresses`
  MODIFY `address_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `admin_users`
--
ALTER TABLE `admin_users`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `coupon_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `delivery_personnel`
--
ALTER TABLE `delivery_personnel`
  MODIFY `delivery_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `ingredients`
--
ALTER TABLE `ingredients`
  MODIFY `ingredient_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `menu_items`
--
ALTER TABLE `menu_items`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `night_specials`
--
ALTER TABLE `night_specials`
  MODIFY `special_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `order_item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `order_tracking`
--
ALTER TABLE `order_tracking`
  MODIFY `tracking_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `payment_transactions`
--
ALTER TABLE `payment_transactions`
  MODIFY `transaction_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `restaurants`
--
ALTER TABLE `restaurants`
  MODIFY `restaurant_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `review_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `shopping_cart`
--
ALTER TABLE `shopping_cart`
  MODIFY `cart_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `addresses`
--
ALTER TABLE `addresses`
  ADD CONSTRAINT `addresses_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `menu_items`
--
ALTER TABLE `menu_items`
  ADD CONSTRAINT `menu_items_ibfk_1` FOREIGN KEY (`restaurant_id`) REFERENCES `restaurants` (`restaurant_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `menu_items_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`);

--
-- Constraints for table `menu_item_ingredients`
--
ALTER TABLE `menu_item_ingredients`
  ADD CONSTRAINT `menu_item_ingredients_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `menu_items` (`item_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `menu_item_ingredients_ibfk_2` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredients` (`ingredient_id`);

--
-- Constraints for table `night_specials`
--
ALTER TABLE `night_specials`
  ADD CONSTRAINT `night_specials_ibfk_1` FOREIGN KEY (`restaurant_id`) REFERENCES `restaurants` (`restaurant_id`),
  ADD CONSTRAINT `night_specials_ibfk_2` FOREIGN KEY (`item_id`) REFERENCES `menu_items` (`item_id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`restaurant_id`) REFERENCES `restaurants` (`restaurant_id`),
  ADD CONSTRAINT `orders_ibfk_3` FOREIGN KEY (`address_id`) REFERENCES `addresses` (`address_id`);

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`item_id`) REFERENCES `menu_items` (`item_id`);

--
-- Constraints for table `order_tracking`
--
ALTER TABLE `order_tracking`
  ADD CONSTRAINT `order_tracking_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  ADD CONSTRAINT `order_tracking_ibfk_2` FOREIGN KEY (`delivery_id`) REFERENCES `delivery_personnel` (`delivery_id`);

--
-- Constraints for table `payment_transactions`
--
ALTER TABLE `payment_transactions`
  ADD CONSTRAINT `payment_transactions_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`);

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`restaurant_id`) REFERENCES `restaurants` (`restaurant_id`),
  ADD CONSTRAINT `reviews_ibfk_3` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`);

--
-- Constraints for table `shopping_cart`
--
ALTER TABLE `shopping_cart`
  ADD CONSTRAINT `shopping_cart_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `shopping_cart_ibfk_2` FOREIGN KEY (`item_id`) REFERENCES `menu_items` (`item_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
