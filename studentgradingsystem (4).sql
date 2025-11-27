-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 17, 2025 at 03:33 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `studentgradingsystem`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id` bigint(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `message` varchar(255) NOT NULL,
  `student_subject_load_id` int(11) DEFAULT NULL,
  `status` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `feedback_replies`
--

CREATE TABLE `feedback_replies` (
  `id` bigint(20) NOT NULL,
  `feedback_id` bigint(11) NOT NULL,
  `reply` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `logs`
--

CREATE TABLE `logs` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `timestamp` timestamp NULL DEFAULT current_timestamp(),
  `created_at` date DEFAULT NULL,
  `updated_at` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `logs`
--

INSERT INTO `logs` (`id`, `user_id`, `timestamp`, `created_at`, `updated_at`) VALUES
(1, 1, '2025-03-13 09:17:46', '2025-03-13', '2025-03-13'),
(2, 1, '2025-03-13 09:18:57', '2025-03-13', '2025-03-13'),
(3, 51, '2025-03-13 09:19:31', '2025-03-13', '2025-03-13'),
(4, 1, '2025-03-13 09:19:45', '2025-03-13', '2025-03-13'),
(5, 1, '2025-03-13 09:20:19', '2025-03-13', '2025-03-13'),
(6, 1, '2025-03-13 09:20:31', '2025-03-13', '2025-03-13'),
(7, 1, '2025-03-13 09:20:55', '2025-03-13', '2025-03-13'),
(8, 1, '2025-03-13 09:22:12', '2025-03-13', '2025-03-13'),
(9, 1, '2025-03-13 12:55:39', '2025-03-13', '2025-03-13'),
(10, 51, '2025-03-13 14:14:40', '2025-03-13', '2025-03-13'),
(11, 1, '2025-03-16 12:00:53', '2025-03-16', '2025-03-16');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_01_31_062716_add_two_factor_columns_to_users_table', 1),
(5, '2025_01_31_070140_add_two_factor_columns_to_users_table', 2),
(6, '2025_02_19_021610_create_subjects_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `programhead`
--

CREATE TABLE `programhead` (
  `id` bigint(11) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `firstName` varchar(255) NOT NULL,
  `lastName` varchar(255) NOT NULL,
  `department` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `school_years`
--

CREATE TABLE `school_years` (
  `id` int(11) NOT NULL,
  `school_year` varchar(255) NOT NULL,
  `semester` varchar(255) NOT NULL,
  `is_current` varchar(11) DEFAULT NULL,
  `created_at` date NOT NULL DEFAULT current_timestamp(),
  `updated_at` date NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `school_years`
--

INSERT INTO `school_years` (`id`, `school_year`, `semester`, `is_current`, `created_at`, `updated_at`) VALUES
(1, '2024-2025', '1st Semester', 'no', '2025-03-12', '2025-03-12'),
(3, '2025-2026', '2nd Semester', 'yes', '2025-03-12', '2025-03-12');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('Y0fOoEqjg2nVR0hwJP9saHf3briz4lRbTaRxO7vj', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/134.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiUklIaEYwckhlc0ZhWFc4S3VhMmpMaVFEMjloWmtKb2QxRWZXNkx1OSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9ncmFkZXM/cGFnZT0xIjt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTt9', 1742128849);

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` bigint(11) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `first_name` varchar(255) NOT NULL,
  `middle_name` varchar(11) DEFAULT NULL,
  `last_name` varchar(255) NOT NULL,
  `year_level` int(11) DEFAULT NULL,
  `section` varchar(255) DEFAULT NULL,
  `program_enrolled` varchar(255) DEFAULT NULL,
  `student_id` bigint(20) DEFAULT NULL,
  `created_at` date DEFAULT current_timestamp(),
  `updated_at` date DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `user_id`, `first_name`, `middle_name`, `last_name`, `year_level`, `section`, `program_enrolled`, `student_id`, `created_at`, `updated_at`) VALUES
(1, 2, 'Karljohn', 'Padilla', 'Garcia', 3, '1', 'yes', 5224643, '2025-03-11', '2025-03-13'),
(2, 3, 'Jericho', 'Curtiz', 'Gapuzan', 3, '2', 'yes', 5224644, '2025-03-11', '2025-03-13'),
(3, 4, 'Deian', 'Navarro', 'Revilla', 3, '1', 'yes', 5224645, '2025-03-11', '2025-03-13'),
(4, 5, 'Jhonbert', 'Pacquiao', 'Noses', 3, '2', 'yes', 5224646, '2025-03-11', '2025-03-13'),
(5, 6, 'Reymarc', 'Pascual', 'Bautista', 2, '1', 'yes', 5224647, '2025-03-11', '2025-03-13'),
(6, 7, 'George', 'Bugaw', 'Pakaw', 3, '1', 'yes', 5224648, '2025-03-11', '2025-03-13'),
(7, 8, 'Isha', 'Nerri', 'Abrigana', 1, '2', 'yes', 5224659, '2025-03-11', '2025-03-13'),
(8, 9, 'Gwennalyn', 'Bautista', 'Saren', 1, '1', 'yes', 5224650, '2025-03-11', '2025-03-13'),
(9, 10, 'Paulo', 'Susan', 'Forbis', 1, '2', 'yes', 5224711, '2025-03-11', '2025-03-13'),
(10, 11, 'Marriejane', 'Connor', 'Lutay', 2, '1', 'yes', 5224712, '2025-03-11', '2025-03-13'),
(11, 12, 'Jefferson', 'Ado', 'Butay', 3, '1', 'yes', 5224713, '2025-03-11', '2025-03-13'),
(12, 13, 'Franklin', 'Furlan', 'Henry', 3, '2', 'yes', 5224714, '2025-03-11', '2025-03-13'),
(13, 14, 'Matthew', 'Smith', 'Revilla', 2, '1', 'yes', 5224715, '2025-03-11', '2025-03-13'),
(14, 15, 'Ryan', 'Zandy', 'Acuin', 2, '2', 'yes', 5224716, '2025-03-11', '2025-03-13'),
(15, 16, 'Dave', 'Vasay', 'Paragat', 3, '1', 'yes', 5224717, '2025-03-11', '2025-03-13'),
(17, 18, 'Art', 'Dayonot', 'Revilla', 1, '1', 'yes', 5224719, '2025-03-11', '2025-03-13'),
(18, 19, 'Charles', 'Permacio', 'Cabahug', 1, '2', 'yes', 5224811, '2025-03-11', '2025-03-13'),
(19, 20, 'Lynnie', 'Dale', 'Ortila', 1, '2', 'yes', 5224812, '2025-03-11', '2025-03-13'),
(20, 21, 'Choleann', 'Napat', 'Rosell', 2, '1', 'yes', 5224813, '2025-03-11', '2025-03-13'),
(21, 22, 'Shanny', 'Arguss', 'Cambuing', 3, '2', 'yes', 5224814, '2025-03-11', '2025-03-13'),
(22, 23, 'Jessa', 'Salvan', 'Pagasaian', 3, '2', 'yes', 5224815, '2025-03-11', '2025-03-13'),
(23, 24, 'Johndee', 'Abrigana', 'Revilla', 2, '1', 'yes', 5224816, '2025-03-11', '2025-03-13'),
(25, 26, 'Joeben', 'Revilla', 'Sarong', 2, '2', 'yes', 5224818, '2025-03-11', '2025-03-13'),
(26, 27, 'Nascer', 'Tapat', 'Loro', 2, '2', 'yes', 5224819, '2025-03-11', '2025-03-13'),
(27, 28, 'Carljames', 'Nahine', 'Basco', 1, '1', 'yes', 5224911, '2025-03-11', '2025-03-13'),
(28, 29, 'Whitnney', 'Nahine', 'Sabella', 1, '2', 'yes', 5224912, '2025-03-11', '2025-03-13'),
(29, 30, 'Kirsten', 'Grenan', 'Flores', 2, '2', 'yes', 5224413, '2025-03-11', '2025-03-13'),
(30, 31, 'Metham', 'della', 'Penna', 3, '1', 'yes', 5224510, '2025-03-11', '2025-03-13'),
(31, 32, 'Leonilo', 'Cabete', 'Bagsic', 3, '1', 'yes', 5224512, '2025-03-11', '2025-03-13'),
(33, 34, 'Reigh', 'Noses', 'Abalde', 3, '1', 'yes', 5224514, '2025-03-11', '2025-03-13'),
(34, 35, 'Shairamae', 'Labrador', 'Saren', 1, '1', 'yes', 5224515, '2025-03-11', '2025-03-13'),
(35, 36, 'Dennis', 'Labrador', 'Saren', 1, '2', 'yes', 5224516, '2025-03-11', '2025-03-13'),
(36, 37, 'Camilleann', 'Espinosa', 'Aranas', 2, '1', 'yes', 5224517, '2025-03-11', '2025-03-13'),
(37, 38, 'Rosevelt', 'Sison', 'Lagmay', 2, '2', 'yes', 5224518, '2025-03-11', '2025-03-13'),
(38, 39, 'Maryjoy', 'Gemba', 'Manatad', 3, '1', 'yes', 5224519, '2025-03-11', '2025-03-13'),
(39, 40, 'Kishha', 'Tulba', 'Maldecir', 1, '2', 'yes', 5224520, '2025-03-11', '2025-03-13'),
(40, 41, 'Janelove', 'Talaman', 'Tumala', 2, '1', 'yes', 5224110, '2025-03-11', '2025-03-13'),
(41, 42, 'Leachin', 'Perez', 'Bugal', 1, '2', 'yes', 5224220, '2025-03-11', '2025-03-13'),
(42, 43, 'Kennie', 'Deocales', 'Mahinay', 3, '1', 'yes', 5224330, '2025-03-11', '2025-03-13'),
(43, 44, 'Relaiza', 'Nahine', 'Ruiz', 3, '1', 'yes', 5224440, '2025-03-11', '2025-03-13'),
(44, 45, 'Princess', 'Roldan', 'Biolan', 3, '2', 'yes', 5224550, '2025-03-11', '2025-03-13'),
(45, 46, 'Blessy', 'Cunahap', 'Comaingking', 2, '1', 'yes', 5224660, '2025-03-11', '2025-03-13'),
(46, 47, 'Isabel', 'Lapiz', 'Obuga', 1, '2', 'yes', 5224770, '2025-03-11', '2025-03-13'),
(47, 48, 'Bryan', 'Panes', 'Timtim', 2, '2', 'yes', 5224880, '2025-03-11', '2025-03-13'),
(48, 49, 'Jhonmark', 'Rubie', 'Patalinghug', 1, '1', 'yes', 5224890, '2025-03-11', '2025-03-13'),
(50, 51, 'Albert', 'James', 'Manas', 2, '2', 'yes', 5224718, '2025-03-11', '2025-03-13'),
(51, 52, 'Angel', 'Suzasan', 'Manangkila', 2, '2', 'yes', 5224817, '2025-03-11', '2025-03-13'),
(52, 53, 'Alquin', 'Revilla', 'Saren', 2, '2', 'yes', 5224513, '2025-03-11', '2025-03-13'),
(53, 54, 'Annarose', 'Gapuzan', 'Garcia', 1, '2', 'yes', 5224010, '2025-03-11', '2025-03-13');

-- --------------------------------------------------------

--
-- Table structure for table `student_subject_loads`
--

CREATE TABLE `student_subject_loads` (
  `id` int(11) NOT NULL,
  `student_id` bigint(20) NOT NULL,
  `subject_id` bigint(20) NOT NULL,
  `prelim_grade` float NOT NULL DEFAULT 0,
  `midterm_grade` float NOT NULL DEFAULT 0,
  `prefinal_grade` float NOT NULL DEFAULT 0,
  `final_grade` float NOT NULL DEFAULT 0,
  `final_average` float NOT NULL DEFAULT 0,
  `school_year_id` bigint(20) DEFAULT NULL,
  `created_at` date DEFAULT NULL,
  `updated_at` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_subject_loads`
--

INSERT INTO `student_subject_loads` (`id`, `student_id`, `subject_id`, `prelim_grade`, `midterm_grade`, `prefinal_grade`, `final_grade`, `final_average`, `school_year_id`, `created_at`, `updated_at`) VALUES
(1, 5, 1, 0, 0, 0, 82, 0, NULL, '2025-03-13', '2025-03-13'),
(2, 5, 2, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(3, 5, 3, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(4, 10, 1, 0, 0, 0, 83, 0, NULL, '2025-03-13', '2025-03-13'),
(5, 10, 2, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(6, 10, 3, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(7, 13, 1, 0, 0, 0, 85, 0, NULL, '2025-03-13', '2025-03-13'),
(8, 13, 2, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(9, 13, 3, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(10, 14, 1, 0, 0, 0, 82, 0, NULL, '2025-03-13', '2025-03-13'),
(11, 14, 2, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(12, 14, 3, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(13, 20, 1, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(14, 20, 2, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(15, 20, 3, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(16, 23, 1, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(17, 23, 2, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(18, 23, 3, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(19, 25, 1, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(20, 25, 2, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(21, 25, 3, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(22, 26, 1, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(23, 26, 2, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(24, 26, 3, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(25, 29, 1, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(26, 29, 2, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(27, 29, 3, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(28, 36, 1, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(29, 36, 2, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(30, 36, 3, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(31, 37, 1, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(32, 37, 2, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(33, 37, 3, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(34, 40, 1, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(35, 40, 2, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(36, 40, 3, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(37, 45, 1, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(38, 45, 2, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(39, 45, 3, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(40, 47, 1, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(41, 47, 2, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(42, 47, 3, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(43, 50, 1, 0, 0, 0, 82, 0, NULL, '2025-03-13', '2025-03-13'),
(44, 50, 2, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(45, 50, 3, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(46, 51, 1, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(47, 51, 2, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(48, 51, 3, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(49, 52, 1, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(50, 52, 2, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(51, 52, 3, 0, 0, 0, 0, 0, 3, '2025-03-13', '2025-03-13'),
(52, 1, 1, 0, 0, 0, 90, 0, NULL, '2025-03-13', '2025-03-13'),
(53, 2, 1, 0, 0, 0, 88, 0, NULL, '2025-03-13', '2025-03-13'),
(54, 3, 1, 0, 0, 0, 89, 0, NULL, '2025-03-13', '2025-03-13'),
(55, 4, 1, 0, 0, 0, 86, 0, NULL, '2025-03-13', '2025-03-13'),
(56, 6, 1, 0, 0, 0, 86, 0, NULL, '2025-03-13', '2025-03-13'),
(57, 7, 1, 0, 0, 0, 88, 0, NULL, '2025-03-13', '2025-03-13'),
(58, 8, 1, 0, 0, 0, 86, 0, NULL, '2025-03-13', '2025-03-13'),
(59, 9, 1, 0, 0, 0, 87, 0, NULL, '2025-03-13', '2025-03-13'),
(60, 11, 1, 0, 0, 0, 82, 0, NULL, '2025-03-13', '2025-03-13'),
(61, 12, 1, 0, 0, 0, 82, 0, NULL, '2025-03-13', '2025-03-13'),
(62, 15, 1, 0, 0, 0, 87, 0, NULL, '2025-03-13', '2025-03-13'),
(63, 18, 1, 0, 0, 0, 85, 0, NULL, '2025-03-13', '2025-03-13'),
(64, 19, 1, 0, 0, 0, 85, 0, NULL, '2025-03-13', '2025-03-13');

-- --------------------------------------------------------

--
-- Table structure for table `subjects`
--

CREATE TABLE `subjects` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `course_no` varchar(255) NOT NULL,
  `descriptive_title` varchar(255) NOT NULL,
  `units` int(11) NOT NULL,
  `pre_requisite` varchar(255) DEFAULT NULL,
  `year_level` int(11) DEFAULT NULL,
  `school_year_id` bigint(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subjects`
--

INSERT INTO `subjects` (`id`, `course_no`, `descriptive_title`, `units`, `pre_requisite`, `year_level`, `school_year_id`, `created_at`, `updated_at`) VALUES
(1, 'IT 22', 'Advanced Database Systems', 3, 'NONE', 2, 3, '2025-03-13 05:03:09', '2025-03-13 05:03:09'),
(2, 'IT 23', 'Systems Integration and Architecture 2', 3, 'NONE', 2, 3, '2025-03-13 05:03:09', '2025-03-13 05:03:09'),
(3, 'IT 24', 'Application Development and Emerging Technologies', 3, 'NONE', 2, 3, '2025-03-13 05:03:09', '2025-03-13 05:03:09');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `user_role` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `two_factor_secret` text DEFAULT NULL,
  `two_factor_recovery_codes` text DEFAULT NULL,
  `two_factor_confirmed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `user_role`, `password`, `two_factor_secret`, `two_factor_recovery_codes`, `two_factor_confirmed_at`, `created_at`, `updated_at`) VALUES
(1, 'admin@gmail.com', 'admin@gmail.com', 'admin', '$2y$12$fECfhhfekC7T5tZd5PVDEumIQscQgd2jduKDi2NpehWwWerm2QdRu', NULL, NULL, NULL, NULL, '2025-03-13 00:57:10'),
(2, NULL, 'Karljohn321@gmail.com', 'student', '$2y$12$6sSUr870z9u67hzqO./1Be/gcb5XamcqM558ftBHoAbAkpY6EBGK6', NULL, NULL, NULL, '2025-03-10 20:00:03', '2025-03-13 06:12:57'),
(3, NULL, 'Jerichogwaps@gmail.com', 'student', '$2y$12$ekP3SYik1vi0tZgtIpXvo.6nDCkuypj3yqQhWlNv9UL6k2QMAejl6', NULL, NULL, NULL, '2025-03-10 20:00:03', '2025-03-13 06:12:58'),
(4, NULL, 'Deianqt01@gmail.com ', 'student', '$2y$12$8HLOnkyH1tcFMjazykTqjOyM0p75Gg6T9SMNlO2GoXM0vMR5ocs5e', NULL, NULL, NULL, '2025-03-10 20:00:03', '2025-03-13 06:12:58'),
(5, NULL, 'Jhonbert22@gmail.com', 'student', '$2y$12$dG/j0yD8Nvin90mOeTVNAeMKBwC8GcTe2QU9N8/c3ha99pNB.yav2', NULL, NULL, NULL, '2025-03-10 20:00:03', '2025-03-13 06:12:58'),
(6, 'Boyax', 'Reymmarc@gmailc.com', 'student', '$2y$12$4mop8zZceA/Mr.5Y5Ee2vO4x7FLNpWCOQwzxYD46OZq4Gxwf7FxUq', NULL, NULL, NULL, '2025-03-10 20:00:04', '2025-03-13 06:12:58'),
(7, NULL, 'Georgepaks@gmailc.com', 'student', '$2y$12$egUugxM7quXYgbfucMt52.lK/MzuEb0lBQJUqkXTyXM3pFBNW7PIS', NULL, NULL, NULL, '2025-03-10 20:00:04', '2025-03-13 06:12:58'),
(8, NULL, 'Ishaqty@gmail.com', 'student', '$2y$12$6tM4K1Hw09SAMIqXzoStG.Ucen8wsRg/.w8aRtu7d5fO.G3TJry9y', NULL, NULL, NULL, '2025-03-10 20:00:04', '2025-03-13 06:12:59'),
(9, NULL, 'Gwennalyn@gmailc.com', 'student', '$2y$12$EzZANPABIcffP.cZyIBZ0eHbYVXBwvEAAiSwbmvSl1lN76MV6H3Xy', NULL, NULL, NULL, '2025-03-10 20:00:04', '2025-03-13 06:12:59'),
(10, NULL, 'Paul0@gmail.com', 'student', '$2y$12$bsU7oT/8D/L5VDzgQZj3O.52hOd.9yFmimPT1VEv.0ZDjcE8/LrJe', NULL, NULL, NULL, '2025-03-10 20:00:04', '2025-03-13 06:12:59'),
(11, NULL, 'Marriejane@gmail.com  ', 'student', '$2y$12$ZDFZdeBDLHJ3ENmb5EDceOqIJ6xM2JjSjqi25BCZhXNTQOCcM6wXW', NULL, NULL, NULL, '2025-03-10 20:00:05', '2025-03-13 06:12:59'),
(12, NULL, 'Sonjeffer@gmail.com', 'student', '$2y$12$90WfgeSyI.0bvaAoa1YGZ.y5VZkrtJlQ/WaF/cYtBWsL6UNdok4.m', NULL, NULL, NULL, '2025-03-10 20:00:05', '2025-03-13 06:12:59'),
(13, NULL, 'Frankk@gmail.com', 'student', '$2y$12$cyLNz8RhntNypOaJ0SYIZOwdxD0naG6FToBg/32pvxzRQeuU9ln1S', NULL, NULL, NULL, '2025-03-10 20:00:05', '2025-03-13 06:13:00'),
(14, NULL, 'Matthewsmith@gmail.com', 'student', '$2y$12$4fkKBXSdU8tvSBySPS/f9eIgCIeXWLCp8MWwl/2Upod4NRVHpoA1S', NULL, NULL, NULL, '2025-03-10 20:00:05', '2025-03-13 06:13:00'),
(15, NULL, 'Ryanzandy@gmail.com', 'student', '$2y$12$rJ61IR9/FPvEB0/AGRvfNeszUYg8mrfD7XmFIfjm7Lo9l.fkEO61S', NULL, NULL, NULL, '2025-03-10 20:00:05', '2025-03-13 06:13:00'),
(16, NULL, 'Davevas@gmail.com', 'student', '$2y$12$TYhyJxeXUE9LJ42nztUKW.qm41aTQuWATYLRwxWqXuE0iOmDuvL5G', NULL, NULL, NULL, '2025-03-10 20:00:06', '2025-03-13 06:13:00'),
(18, NULL, 'Arttdayonot@gmail.com', 'student', '$2y$12$z3TXtCerIs2EZiz.s4ReYOmmYQha97SdaVgGxe4B5/It7fGsTnUne', NULL, NULL, NULL, '2025-03-10 20:00:06', '2025-03-13 06:13:01'),
(19, NULL, 'Charlesty@gmail.com', 'student', '$2y$12$VPkjBFX.lQ0eJcuaGFRTU.CzHYkbLFQi7SXhPShCxy3Dbd3D.FXFS', NULL, NULL, NULL, '2025-03-10 20:00:06', '2025-03-13 06:13:01'),
(20, NULL, 'Lynniebuty@gmail.com', 'student', '$2y$12$njHypyv1.QYHOOAK9EQnxu54kbJ3FbWDNfIdg1fDsigquteDIp7sS', NULL, NULL, NULL, '2025-03-10 20:00:06', '2025-03-13 06:13:01'),
(21, NULL, 'Choleannq@gmail.com', 'student', '$2y$12$oBZYuduRLEZDKv4jih9Yx.TrZvND7pZiQKa3pWbFP/7yXOblwdemm', NULL, NULL, NULL, '2025-03-10 20:00:06', '2025-03-13 06:13:01'),
(22, NULL, 'Shanny08@gmail.com', 'student', '$2y$12$cb/gE9zK1e/z1BW1g6XHSupJk7XemJH.v/UNj/yzBZ5w1CB59g8Ha', NULL, NULL, NULL, '2025-03-10 20:00:07', '2025-03-13 06:13:01'),
(23, NULL, 'Jessasalvan@gmailc.om', 'student', '$2y$12$qcTaMCisEHKkr1qmbQ1xT.do82eXidirMWJqHE4mVwSBOYbuXsPCi', NULL, NULL, NULL, '2025-03-10 20:00:07', '2025-03-13 06:13:01'),
(24, NULL, 'Johndee@gmail.com', 'student', '$2y$12$l/KTECUdOCM06vdkB8VL4Oo92NcAYKphG8ApoTh458DIi9iqhMtbm', NULL, NULL, NULL, '2025-03-10 20:00:07', '2025-03-13 06:13:02'),
(26, NULL, 'Joeben@gmail.com', 'student', '$2y$12$TXhgQqDNPtkou.tsYWPDOuhRKY/oh2WzbwMQt2DpuyEsIOy6gH30K', NULL, NULL, NULL, '2025-03-10 20:00:07', '2025-03-13 06:13:02'),
(27, NULL, 'Nascerloro@gmail.com', 'student', '$2y$12$.SdoTQVw/yqJkQzS9WBH3.E06jx9kdfw5vwDeJ/Cu9tuMWkSa8Jhi', NULL, NULL, NULL, '2025-03-10 20:00:08', '2025-03-13 06:13:02'),
(28, NULL, 'Carljames@gmail.com', 'student', '$2y$12$Z4UOMwaqWm2ZEhoV2q0NgujEizP78lprC2w1hSgcdArjF8OFEs4se', NULL, NULL, NULL, '2025-03-10 20:00:08', '2025-03-13 06:13:02'),
(29, NULL, 'Whittneyy@gmail.com', 'student', '$2y$12$umhvtBGNA.xZmpa8Q28eg.egde0bs8pJNC3t7MLZAE87wU9zKd8Fu', NULL, NULL, NULL, '2025-03-10 20:00:08', '2025-03-13 06:13:03'),
(30, NULL, 'Kirstengrenan@gmail.com', 'student', '$2y$12$fYMPg2o72rrxvZzrKWpj2efv3.XAWAei1XxOh2mxWgRhMYaE0pTea', NULL, NULL, NULL, '2025-03-10 20:00:08', '2025-03-13 06:13:03'),
(31, NULL, 'Metham@gmail.com', 'student', '$2y$12$ujN2UEFYhMzbBd6f4AGGauB3x63h3dxcEVzV6DLx3B8kLKfVIADlq', NULL, NULL, NULL, '2025-03-10 20:00:08', '2025-03-13 06:13:03'),
(32, NULL, 'Leonilo03@gmail.com', 'student', '$2y$12$sSlHDJuW2c/NAd9ZeafC6un90C.WGmGiG1Q/4axxw3Yp9k3dg58V.', NULL, NULL, NULL, '2025-03-10 20:00:09', '2025-03-13 06:13:03'),
(34, NULL, 'ReighNoses@gmail.com', 'student', '$2y$12$F1.b8v2pkdEw7pvAheb2V.CW8K9juVQdHyWiSMsB4SNJVSkAS1EFi', NULL, NULL, NULL, '2025-03-10 20:00:09', '2025-03-13 06:13:04'),
(35, NULL, 'Shairamae@Gmail.com', 'student', '$2y$12$juXnnWEHVSPNIQ9mS57a5.axhCmjEAtpy32UMORd/eKQy8Co8WGLC', NULL, NULL, NULL, '2025-03-10 20:00:09', '2025-03-13 06:13:04'),
(36, NULL, 'Dennis00@gmail.com', 'student', '$2y$12$XpmowQZjcTFKBFlYOxqXLuGW9pVDU/lihOkc/bor4tVzVuYj0YcKG', NULL, NULL, NULL, '2025-03-10 20:00:09', '2025-03-13 06:13:04'),
(37, NULL, 'Camilleann@gmail.com', 'student', '$2y$12$4k6nAYjFKHQcMr/v/L5mLu5aX5o0gY8RKuGZ/gXug4njUz2IieRsq', NULL, NULL, NULL, '2025-03-10 20:00:10', '2025-03-13 06:13:04'),
(38, NULL, 'Rosevelt77@gmail.com', 'student', '$2y$12$GwQb6T6ml67EdpWUy71TheQRN.fHeyyszwDsD.aGW8exswoEcLDpe', NULL, NULL, NULL, '2025-03-10 20:00:10', '2025-03-13 06:13:04'),
(39, NULL, 'Maryjoygemba@gmail.com', 'student', '$2y$12$Eq1CqI7NnBM78IpcRpj3ZuyrW8sn2e2L6bKT0bj22GsHZ3UyEew8y', NULL, NULL, NULL, '2025-03-10 20:00:10', '2025-03-13 06:13:04'),
(40, NULL, 'Kishhatulba@gmail.com', 'student', '$2y$12$pItrtSUUj0AJ99JLqKWJAO140kD/.NAE/qDAeGFtAakxSy8h.W4lC', NULL, NULL, NULL, '2025-03-10 20:00:10', '2025-03-13 06:13:05'),
(41, NULL, 'Janelove@gmail.com', 'student', '$2y$12$h5s6ehR9rnQz1YMemzHjDu1BlzlB.2GIWTAwbIhTmHTZVG3iK4gGi', NULL, NULL, NULL, '2025-03-10 20:00:10', '2025-03-13 06:13:05'),
(42, NULL, 'Leachinpez@gmail.com', 'student', '$2y$12$Tyr5auxQhfmvdG7WI.VIVOBuFSNbwFW6HbipZQbUGvww5nsXjdow2', NULL, NULL, NULL, '2025-03-10 20:00:10', '2025-03-13 06:13:05'),
(43, NULL, 'Keniiedeocales@gmial.com', 'student', '$2y$12$CKx1UKjUqHklEEW3OLadfu0RL1BHFnaY2yvaoXf0eNzI/xcBwM2SK', NULL, NULL, NULL, '2025-03-10 20:00:11', '2025-03-13 06:13:05'),
(44, NULL, 'Relaizanahine@gmail.com', 'student', '$2y$12$mqC7z95nr3bzkN1d8wUedu2/wfipmuJmZtGSp2p97TKmr2RVC6Q6.', NULL, NULL, NULL, '2025-03-10 20:00:11', '2025-03-13 06:13:05'),
(45, NULL, 'Princessroldan@gmail.com', 'student', '$2y$12$nSdD9rUpioxrepDxT.wrq.cWBXYbes9apm9q6dUY9YiFuukK896re', NULL, NULL, NULL, '2025-03-10 20:00:11', '2025-03-13 06:13:06'),
(46, NULL, 'Blessycunahap@gmail.com', 'student', '$2y$12$Pi0a373oEcNEdWy0SPPXruYqWpId.zmSEqUG3q8YstinlP027BStm', NULL, NULL, NULL, '2025-03-10 20:00:11', '2025-03-13 06:13:06'),
(47, NULL, 'Isabellapiz@gmail.com', 'student', '$2y$12$hyyuINRXu0Rsd2B3mAqTeO68iaCjecU29R2gKtZtON9BMocM7.AW6', NULL, NULL, NULL, '2025-03-10 20:00:11', '2025-03-13 06:13:06'),
(48, NULL, 'Brayanpanes@gmail.com', 'student', '$2y$12$kd4zf27C8SOFHzuCAVeeauIzhduAcFuoMI.3laAvLJaiBQA/b/hbW', NULL, NULL, NULL, '2025-03-10 20:00:12', '2025-03-13 06:13:06'),
(49, NULL, 'Jhonmark@gmial.com', 'student', '$2y$12$O4qsTfqERq96btspC4olbe76FL1XYnfTMvHkitvbnQnVzL1JF39cC', NULL, NULL, NULL, '2025-03-10 20:00:12', '2025-03-13 06:13:06'),
(51, 'huhu', 'Albertmanas@gmail.com', 'student', '$2y$12$VgDlZlKwPDSKTZ.L5aKQTuo8Ur8EQvVEueUmRxjgEukLg4aYZPSFG', NULL, NULL, NULL, '2025-03-10 20:10:08', '2025-03-13 06:13:00'),
(52, NULL, 'Angelsuzasan@gmail.com', 'student', '$2y$12$BtQtO8nxtGwfMHZwsRILGexgbjAOylUUZ0N2Jpb8LsA63NloBkbha', NULL, NULL, NULL, '2025-03-10 20:10:10', '2025-03-13 06:13:02'),
(53, NULL, 'AlquinRevilla@gmial.com', 'student', '$2y$12$p63YkmeVUfpEr3ShNSgfBODm8isisP/fxr.aHodO.IdevTmbAgOIC', NULL, NULL, NULL, '2025-03-10 20:10:11', '2025-03-13 06:13:03'),
(54, 'boy choy', 'Annarosegwapa@gmail.com', 'student', '$2y$12$1d0oadFDg8B1ZSBphdfUQetZzNiGRlX5JXJB83toiKeD0yQERKaEO', NULL, NULL, NULL, '2025-03-10 20:10:15', '2025-03-13 06:13:07');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_student_id` (`student_id`),
  ADD KEY `fk_subject_id` (`subject_id`);

--
-- Indexes for table `feedback_replies`
--
ALTER TABLE `feedback_replies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `logs`
--
ALTER TABLE `logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_user_id` (`user_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `programhead`
--
ALTER TABLE `programhead`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_user_id` (`user_id`);

--
-- Indexes for table `school_years`
--
ALTER TABLE `school_years`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_user_id` (`user_id`);

--
-- Indexes for table `student_subject_loads`
--
ALTER TABLE `student_subject_loads`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `subjects_course_no_unique` (`course_no`);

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
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` bigint(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `feedback_replies`
--
ALTER TABLE `feedback_replies`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `logs`
--
ALTER TABLE `logs`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `programhead`
--
ALTER TABLE `programhead`
  MODIFY `id` bigint(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `school_years`
--
ALTER TABLE `school_years`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` bigint(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT for table `student_subject_loads`
--
ALTER TABLE `student_subject_loads`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT for table `subjects`
--
ALTER TABLE `subjects`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `students`
--
ALTER TABLE `students`
  ADD CONSTRAINT `fk_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
