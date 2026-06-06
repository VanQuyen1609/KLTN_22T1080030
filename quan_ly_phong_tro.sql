-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 06, 2026 at 04:17 PM
-- Server version: 10.4.24-MariaDB
-- PHP Version: 8.1.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `quan_ly_phong_tro`
--

-- --------------------------------------------------------

--
-- Table structure for table `assets`
--

CREATE TABLE `assets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `room_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `condition` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `buildings`
--

CREATE TABLE `buildings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `buildings`
--

INSERT INTO `buildings` (`id`, `name`, `address`, `description`, `created_at`, `updated_at`) VALUES
(3, 'Nhà trọ HX', '21 Hương Xuân, Hương Trà, Thừa Thiên Huế', 'Phòng đẹp chât lượng', '2026-05-27 01:03:53', '2026-05-27 01:05:42');

-- --------------------------------------------------------

--
-- Table structure for table `chat_history`
--

CREATE TABLE `chat_history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `ai_response` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `intent` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contracts`
--

CREATE TABLE `contracts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `room_id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `deposit` decimal(15,2) NOT NULL DEFAULT 0.00,
  `room_price` decimal(15,2) NOT NULL DEFAULT 0.00,
  `status` enum('active','expired','canceled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `content_pdf` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contracts`
--

INSERT INTO `contracts` (`id`, `room_id`, `tenant_id`, `start_date`, `end_date`, `deposit`, `room_price`, `status`, `content_pdf`, `created_at`, `updated_at`) VALUES
(5, 21, 8, '2026-01-31', '2030-01-31', '5000000.00', '0.00', 'active', NULL, '2026-05-30 18:57:56', '2026-05-30 18:57:56'),
(6, 22, 7, '2026-05-31', '2030-01-31', '5000000.00', '0.00', 'active', NULL, '2026-05-30 19:01:08', '2026-05-30 19:01:08'),
(7, 23, 6, '2026-05-31', '2030-01-31', '1000000.00', '0.00', 'active', NULL, '2026-05-30 19:01:50', '2026-05-30 19:01:50'),
(10, 24, 2, '2026-06-04', '2028-06-04', '5000000.00', '0.00', 'active', NULL, '2026-06-04 00:24:52', '2026-06-04 00:24:52');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoices`
--

CREATE TABLE `invoices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `contract_id` bigint(20) UNSIGNED NOT NULL,
  `month` int(11) NOT NULL,
  `year` int(11) NOT NULL,
  `total_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `status` enum('unpaid','paid','partial') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unpaid',
  `payment_date` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `invoices`
--

INSERT INTO `invoices` (`id`, `contract_id`, `month`, `year`, `total_amount`, `status`, `payment_date`, `created_at`, `updated_at`) VALUES
(11, 5, 5, 2026, '255000.00', 'unpaid', NULL, '2026-05-30 19:29:27', '2026-05-30 19:29:27'),
(17, 10, 6, 2026, '150000.00', 'unpaid', NULL, '2026-06-04 00:39:25', '2026-06-04 00:39:25');

-- --------------------------------------------------------

--
-- Table structure for table `invoice_details`
--

CREATE TABLE `invoice_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `invoice_id` bigint(20) UNSIGNED NOT NULL,
  `service_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `unit_price` decimal(15,2) NOT NULL,
  `sub_total` decimal(15,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `invoice_details`
--

INSERT INTO `invoice_details` (`id`, `invoice_id`, `service_id`, `name`, `quantity`, `unit_price`, `sub_total`, `created_at`, `updated_at`) VALUES
(37, 11, NULL, 'Tiền phòng', 1, '0.00', '0.00', '2026-05-30 19:29:27', '2026-05-30 19:29:27'),
(38, 11, 1, 'Điện', 30, '3500.00', '105000.00', '2026-05-30 19:29:27', '2026-05-30 19:29:27'),
(39, 11, 3, 'Internet', 1, '100000.00', '100000.00', '2026-05-30 19:29:27', '2026-05-30 19:29:27'),
(40, 11, 4, 'Rác', 1, '50000.00', '50000.00', '2026-05-30 19:29:27', '2026-05-30 19:29:27'),
(56, 17, NULL, 'Tiền phòng', 1, '0.00', '0.00', '2026-06-04 00:39:25', '2026-06-04 00:39:25'),
(57, 17, 3, 'Internet', 1, '100000.00', '100000.00', '2026-06-04 00:39:25', '2026-06-04 00:39:25'),
(58, 17, 4, 'Rác', 1, '50000.00', '50000.00', '2026-06-04 00:39:25', '2026-06-04 00:39:25');

-- --------------------------------------------------------

--
-- Table structure for table `issues`
--

CREATE TABLE `issues` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `room_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `responsible_party` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Lỗi do ai',
  `repair_cost` decimal(15,2) NOT NULL DEFAULT 0.00 COMMENT 'Chi phí sửa chữa',
  `payer` enum('owner','tenant','shared') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'owner' COMMENT 'Ai trả chi phí',
  `image_proof` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `priority` enum('low','medium','high') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'medium',
  `status` enum('pending','fixing','resolved') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `admin_note` text COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Ghi chú của quản trị viên',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `issues`
--

INSERT INTO `issues` (`id`, `room_id`, `user_id`, `title`, `description`, `responsible_party`, `repair_cost`, `payer`, `image_proof`, `priority`, `status`, `admin_note`, `created_at`, `updated_at`) VALUES
(4, 21, 8, 'Hỏng vòi nước', 'Bị rò rỉ nước ở vòi sen', NULL, '0.00', 'owner', NULL, 'low', 'pending', NULL, '2026-05-30 19:30:10', '2026-06-04 00:26:31'),
(5, 22, 7, 'Mất điện', 'Đèn nhà vệ sinh không bật được.', NULL, '0.00', 'owner', NULL, 'low', 'pending', NULL, '2026-06-04 00:28:17', '2026-06-04 00:28:17');

-- --------------------------------------------------------

--
-- Table structure for table `meter_readings`
--

CREATE TABLE `meter_readings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `room_id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `old_value` int(11) NOT NULL,
  `new_value` int(11) NOT NULL,
  `image_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ai_confidence` double(8,2) DEFAULT NULL,
  `read_date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `meter_readings`
--

INSERT INTO `meter_readings` (`id`, `room_id`, `type`, `old_value`, `new_value`, `image_path`, `ai_confidence`, `read_date`, `created_at`, `updated_at`) VALUES
(37, 21, 'electricity', 2000, 2030, NULL, NULL, '2026-05-31', '2026-05-30 19:28:21', '2026-05-30 19:28:21'),
(41, 22, 'electricity', 97550, 97560, NULL, NULL, '2026-05-31', '2026-05-31 02:59:14', '2026-05-31 02:59:14'),
(42, 21, 'electricity', 2030, 97612, NULL, NULL, '2026-05-31', '2026-05-31 03:17:44', '2026-05-31 03:17:44');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2026_03_11_123120_create_buildings_table', 1),
(6, '2026_03_11_123219_create_rooms_table', 1),
(7, '2026_03_11_123229_create_services_table', 1),
(8, '2026_03_11_123238_create_profiles_table', 1),
(9, '2026_03_11_123248_create_contracts_table', 1),
(10, '2026_03_11_123258_create_assets_table', 1),
(11, '2026_03_11_123307_create_room_members_table', 1),
(12, '2026_03_11_123318_create_meter_readings_table', 1),
(13, '2026_03_11_123328_create_invoices_table', 1),
(14, '2026_03_11_123338_create_invoice_details_table', 1),
(15, '2026_03_11_123347_create_issues_table', 1),
(16, '2026_03_11_123357_create_parking_cards_table', 1),
(17, '2026_03_11_123407_create_notifications_table', 1),
(18, '2026_03_11_123417_create_chat_history_table', 1),
(19, '2026_03_11_183239_create_system_settings_table', 2),
(20, '2026_05_08_042813_add_cost_fields_to_issues_table', 3);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `title`, `content`, `is_read`, `created_at`, `updated_at`) VALUES
(1, 2, 'Thông báo lịch thu tiền phòng', 'Chào bạn, từ tháng tới tiền phòng sẽ được thu vào mùng 5 hàng tháng qua hình thức chuyển khoản.', 1, '2026-03-11 07:09:47', '2026-03-11 10:56:08'),
(2, 3, 'Lời nhắc bảo trì điện', 'Khu trọ sẽ tạm ngắt điện vào 9h sáng chủ nhật tuần này để bảo trì trạm biến áp.', 1, '2026-03-11 07:09:47', '2026-03-11 07:09:47'),
(3, 1, '⚠️ Hợp đồng hết hạn: Phòng HX04', 'Hợp đồng của khách thuê \"Nguyen Văn A\" tại phòng HX04 đã hết hạn vào ngày 31/05/2026. Phòng đã được trả về trạng thái trống.', 0, '2026-05-31 20:20:27', '2026-05-31 20:20:27'),
(4, 5, '⚠️ Hợp đồng hết hạn: Phòng HX04', 'Hợp đồng của khách thuê \"Nguyen Văn A\" tại phòng HX04 đã hết hạn vào ngày 31/05/2026. Phòng đã được trả về trạng thái trống.', 0, '2026-05-31 20:20:27', '2026-05-31 20:20:27');

-- --------------------------------------------------------

--
-- Table structure for table `parking_cards`
--

CREATE TABLE `parking_cards` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `license_plate` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `vehicle_type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `card_number` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `parking_cards`
--

INSERT INTO `parking_cards` (`id`, `user_id`, `license_plate`, `vehicle_type`, `card_number`, `created_at`, `updated_at`) VALUES
(1, 2, '29-K312.71', 'Xe máy', 'PC-7023', '2026-03-11 07:09:47', '2026-03-11 07:09:47'),
(2, 3, '29-Y678.34', 'Xe máy', 'PC-2318', '2026-03-11 07:09:47', '2026-03-11 07:09:47'),
(3, 4, '29-R417.72', 'Xe máy', 'PC-8800', '2026-03-11 07:09:47', '2026-03-11 07:09:47'),
(4, 5, '29-R472.38', 'Xe máy', 'PC-2649', '2026-03-11 07:09:47', '2026-03-11 07:09:47');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `profiles`
--

CREATE TABLE `profiles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `id_card_number` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gender` enum('male','female','other') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `profiles`
--

INSERT INTO `profiles` (`id`, `user_id`, `id_card_number`, `dob`, `address`, `gender`, `created_at`, `updated_at`) VALUES
(1, 7, '046204005874', '2004-09-02', '1 Nguyễn Huệ', NULL, '2026-05-31 20:26:20', '2026-06-04 00:09:17');

-- --------------------------------------------------------

--
-- Table structure for table `rooms`
--

CREATE TABLE `rooms` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `building_id` bigint(20) UNSIGNED NOT NULL,
  `room_number` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(15,2) NOT NULL,
  `max_people` int(11) NOT NULL DEFAULT 2,
  `status` enum('empty','rented','maintenance') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'empty',
  `area` double(8,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rooms`
--

INSERT INTO `rooms` (`id`, `building_id`, `room_number`, `price`, `max_people`, `status`, `area`, `created_at`, `updated_at`) VALUES
(21, 3, 'HX01', '5000000.00', 2, 'rented', 15.50, '2026-05-30 18:51:34', '2026-05-30 18:57:56'),
(22, 3, 'HX02', '5000000.00', 2, 'rented', 15.50, '2026-05-30 18:52:22', '2026-05-30 19:01:08'),
(23, 3, 'HX03', '5000000.00', 2, 'rented', 20.00, '2026-05-30 18:52:41', '2026-05-30 19:01:50'),
(24, 3, 'HX04', '5000000.00', 2, 'rented', 25.00, '2026-05-31 03:10:41', '2026-06-04 00:24:52'),
(25, 3, 'HX05', '5000000.00', 2, 'empty', 15.00, '2026-06-04 00:21:26', '2026-06-04 00:21:26'),
(26, 3, 'HX06', '10000000.00', 2, 'empty', 25.00, '2026-06-04 00:21:52', '2026-06-04 00:21:52'),
(27, 3, 'HX07', '15000000.00', 2, 'empty', 25.50, '2026-06-04 00:23:42', '2026-06-04 00:23:42');

-- --------------------------------------------------------

--
-- Table structure for table `room_members`
--

CREATE TABLE `room_members` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `room_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_card_number` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit_price` decimal(15,2) NOT NULL,
  `unit` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `name`, `unit_price`, `unit`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Điện', '3500.00', 'kWh', 'Tiền điện tính theo số ký', '2026-03-11 07:09:46', '2026-03-11 07:09:46'),
(2, 'Nước', '15000.00', 'm3', 'Tiền nước tính theo khối', '2026-03-11 07:09:46', '2026-03-11 07:09:46'),
(3, 'Internet', '100000.00', 'tháng', 'Phí internet cáp quang', '2026-03-11 07:09:46', '2026-03-11 07:09:46'),
(4, 'Rác', '50000.00', 'tháng', 'Phí thu gom rác', '2026-03-11 07:09:46', '2026-03-11 07:09:46'),
(5, 'Gửi xe', '100000.00', 'xe', 'Gửi xe trong hầm nhà', '2026-03-11 10:42:41', '2026-03-11 11:26:07');

-- --------------------------------------------------------

--
-- Table structure for table `system_settings`
--

CREATE TABLE `system_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `system_settings`
--

INSERT INTO `system_settings` (`id`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1, 'bank_name', 'VietinBank', '2026-03-11 11:39:16', '2026-05-27 01:31:25'),
(2, 'bank_account_holder', 'NGUYEN VAN QUYEN', '2026-03-11 11:39:16', '2026-05-27 01:31:25'),
(3, 'bank_account_number', '101877011118', '2026-03-11 11:39:16', '2026-05-27 01:31:25'),
(4, 'system_name', 'Quản lý Phòng trọ', '2026-03-11 11:39:16', '2026-03-11 11:39:16'),
(5, 'contact_phone', '0354693200\r\n', '2026-03-11 11:39:16', '2026-03-11 11:39:16'),
(6, 'openrouter_api_key', 'YOUR_API_KEY_HERE', '2026-05-12 22:06:46', '2026-05-21 23:42:45'),
(7, 'openrouter_model', 'openai/gpt-oss-120b:free', '2026-05-12 22:06:46', '2026-05-12 22:06:46');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` enum('admin','tenant') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'tenant',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `phone`, `avatar`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Quản trị viên', 'admin@example.com', NULL, '$2a$10$vy3dk68fYa.gYrD729DoWuTOZWybc0t19eGC0Rsx4bM6uSN8Y71ZK', '0988888888', NULL, 'admin', NULL, '2026-03-11 07:09:45', '2026-03-11 07:09:45'),
(2, 'Nguyễn Văn A', 'tenant1@example.com', NULL, '$2a$10$vy3dk68fYa.gYrD729DoWuTOZWybc0t19eGC0Rsx4bM6uSN8Y71ZK', '0912345678', NULL, 'tenant', NULL, '2026-03-11 07:09:46', '2026-03-11 07:09:46'),
(3, 'Trần Thị B', 'tenant2@example.com', NULL, '$2a$10$vy3dk68fYa.gYrD729DoWuTOZWybc0t19eGC0Rsx4bM6uSN8Y71ZK', '0923456789', NULL, 'tenant', NULL, '2026-03-11 07:09:46', '2026-03-11 07:09:46'),
(4, 'Lê Văn C', 'tenant3@example.com', NULL, '$2a$10$vy3dk68fYa.gYrD729DoWuTOZWybc0t19eGC0Rsx4bM6uSN8Y71ZK', '0934567890', NULL, 'tenant', NULL, '2026-03-11 07:09:46', '2026-03-11 07:09:46'),
(5, 'Nguyễn Văn Quyến', 'nvquyen160904@gmail.com', NULL, '$2a$10$vy3dk68fYa.gYrD729DoWuTOZWybc0t19eGC0Rsx4bM6uSN8Y71ZK', '0354693200', NULL, 'admin', NULL, '2026-03-11 07:09:46', '2026-03-11 07:09:46'),
(6, 'Hoàng Đức', 'hoangduc@gmail.com', NULL, '$2y$10$LUeLveZgcb0olXzYbvXq5.e0sE8X6oiGlF0.pXBf7O3vAjH2Jta3u', '0974133532', NULL, 'tenant', NULL, '2026-05-27 01:09:09', '2026-05-27 01:09:09'),
(7, 'Nguyễn Văn Chiến', 'nvchien@gmail.com', NULL, '$2y$10$vfMx31MZIgskjgELnVRA/Okr0kaUsZrz/VaxOSjWysSx71hmXzjcK', '0369987412', NULL, 'tenant', NULL, '2026-05-27 01:23:41', '2026-05-27 01:23:41'),
(8, 'Nguyễn Văn Quý', 'nvquy@gmail.com', NULL, '$2y$10$2ofllBYwdWp77mkOk/i/6OPBn7DEV.GzQsPTrNOYYmnUiiWaJg0Wu', '0963587412', NULL, 'tenant', NULL, '2026-05-30 18:56:31', '2026-05-30 23:41:05'),
(9, 'Nguyễn Văn Quang', 'nvquyen@gmail.com', NULL, '$2y$10$zA2T2mNy0UE0vOJQHh5V8es0ClTY3kgAfx4lBzosRfzuDEU.TtpJK', '01478952626', NULL, 'tenant', NULL, '2026-05-31 02:43:12', '2026-05-31 02:43:12'),
(10, 'Nguyen Văn A', 'nvana@gmail.com', NULL, '$2y$10$e3joIZG6BocqDxvTHuYf6Ors5kIrQ6f8Qip9c0Ukbq7wVmkXhZ2bW', '01584518844', NULL, 'tenant', NULL, '2026-05-31 03:13:39', '2026-05-31 03:13:39');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `assets`
--
ALTER TABLE `assets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `assets_room_id_foreign` (`room_id`);

--
-- Indexes for table `buildings`
--
ALTER TABLE `buildings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `chat_history`
--
ALTER TABLE `chat_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `chat_history_user_id_foreign` (`user_id`);

--
-- Indexes for table `contracts`
--
ALTER TABLE `contracts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `contracts_room_id_foreign` (`room_id`),
  ADD KEY `contracts_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `invoices`
--
ALTER TABLE `invoices`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoices_contract_id_foreign` (`contract_id`);

--
-- Indexes for table `invoice_details`
--
ALTER TABLE `invoice_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoice_details_invoice_id_foreign` (`invoice_id`),
  ADD KEY `invoice_details_service_id_foreign` (`service_id`);

--
-- Indexes for table `issues`
--
ALTER TABLE `issues`
  ADD PRIMARY KEY (`id`),
  ADD KEY `issues_room_id_foreign` (`room_id`),
  ADD KEY `issues_user_id_foreign` (`user_id`);

--
-- Indexes for table `meter_readings`
--
ALTER TABLE `meter_readings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `meter_readings_room_id_foreign` (`room_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_user_id_foreign` (`user_id`);

--
-- Indexes for table `parking_cards`
--
ALTER TABLE `parking_cards`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `parking_cards_card_number_unique` (`card_number`),
  ADD KEY `parking_cards_user_id_foreign` (`user_id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `profiles`
--
ALTER TABLE `profiles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `profiles_id_card_number_unique` (`id_card_number`),
  ADD KEY `profiles_user_id_foreign` (`user_id`);

--
-- Indexes for table `rooms`
--
ALTER TABLE `rooms`
  ADD PRIMARY KEY (`id`),
  ADD KEY `rooms_building_id_foreign` (`building_id`);

--
-- Indexes for table `room_members`
--
ALTER TABLE `room_members`
  ADD PRIMARY KEY (`id`),
  ADD KEY `room_members_room_id_foreign` (`room_id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `system_settings_key_unique` (`key`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `assets`
--
ALTER TABLE `assets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `buildings`
--
ALTER TABLE `buildings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `chat_history`
--
ALTER TABLE `chat_history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `contracts`
--
ALTER TABLE `contracts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `invoices`
--
ALTER TABLE `invoices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `invoice_details`
--
ALTER TABLE `invoice_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=59;

--
-- AUTO_INCREMENT for table `issues`
--
ALTER TABLE `issues`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `meter_readings`
--
ALTER TABLE `meter_readings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `parking_cards`
--
ALTER TABLE `parking_cards`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `profiles`
--
ALTER TABLE `profiles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `rooms`
--
ALTER TABLE `rooms`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `room_members`
--
ALTER TABLE `room_members`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `system_settings`
--
ALTER TABLE `system_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `assets`
--
ALTER TABLE `assets`
  ADD CONSTRAINT `assets_room_id_foreign` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `chat_history`
--
ALTER TABLE `chat_history`
  ADD CONSTRAINT `chat_history_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `contracts`
--
ALTER TABLE `contracts`
  ADD CONSTRAINT `contracts_room_id_foreign` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `contracts_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `invoices`
--
ALTER TABLE `invoices`
  ADD CONSTRAINT `invoices_contract_id_foreign` FOREIGN KEY (`contract_id`) REFERENCES `contracts` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `invoice_details`
--
ALTER TABLE `invoice_details`
  ADD CONSTRAINT `invoice_details_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `invoice_details_service_id_foreign` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `issues`
--
ALTER TABLE `issues`
  ADD CONSTRAINT `issues_room_id_foreign` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `issues_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `meter_readings`
--
ALTER TABLE `meter_readings`
  ADD CONSTRAINT `meter_readings_room_id_foreign` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `parking_cards`
--
ALTER TABLE `parking_cards`
  ADD CONSTRAINT `parking_cards_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `profiles`
--
ALTER TABLE `profiles`
  ADD CONSTRAINT `profiles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `rooms`
--
ALTER TABLE `rooms`
  ADD CONSTRAINT `rooms_building_id_foreign` FOREIGN KEY (`building_id`) REFERENCES `buildings` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `room_members`
--
ALTER TABLE `room_members`
  ADD CONSTRAINT `room_members_room_id_foreign` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
