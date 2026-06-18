-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: May 19, 2026 at 05:20 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `silau`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `history_chat`
--

CREATE TABLE `history_chat` (
  `id` int NOT NULL,
  `id_laporan` varchar(50) NOT NULL,
  `user_chat` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `petugas_chat` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `user` tinyint(1) NOT NULL DEFAULT '1',
  `nama_petugas` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `waktu` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `history_chat`
--

INSERT INTO `history_chat` (`id`, `id_laporan`, `user_chat`, `petugas_chat`, `user`, `nama_petugas`, `waktu`) VALUES
(1, 'LPJ-0008', 'tes', 'tes1', 1, NULL, '2025-12-06 18:51:15'),
(2, 'LPJ-0008', NULL, 'tes1', 0, NULL, '2025-12-06 18:51:15'),
(3, 'LPJ-0008', 'tes', NULL, 1, NULL, '2025-12-06 19:09:30'),
(4, 'LPJ-0008', 'p', NULL, 1, NULL, '2025-12-06 19:10:09'),
(5, 'LPJ-0008', 'p', NULL, 1, NULL, '2025-12-06 19:10:32'),
(6, 'LPJ-0008', 'tes', NULL, 1, NULL, '2025-12-06 19:14:39'),
(7, 'LPJ-0008', NULL, 'Hallo saya', 0, NULL, '2025-12-06 19:25:01'),
(8, 'LPJ-0008', NULL, 'saya petugas dishub', 0, 'Tes', '2025-12-06 12:29:00'),
(9, 'LPJ-0008', NULL, 'tes', 0, 'Tes', '2025-12-06 12:35:36'),
(10, 'LPJ-0008', NULL, 'tes', 0, 'Tes', '2025-12-06 19:36:04'),
(11, 'LPJ-0008', 'P', NULL, 1, NULL, '2025-12-07 10:37:50'),
(12, 'LPJ-0008', 'U', NULL, 1, NULL, '2025-12-07 10:38:25'),
(13, 'LPJ-0009', NULL, 'Halo saya petugas bisa berikan lebih detail masalahnya', 0, 'rizal', '2025-12-07 10:51:42'),
(14, 'LPJ-0009', 'disini ada tiang rubuh bisa bantu perbaiki', NULL, 1, NULL, '2025-12-07 10:52:00'),
(15, 'LPJ-0009', NULL, 'oke baik akan kami cek', 0, 'rizal', '2025-12-07 10:52:20'),
(16, 'LPJ-0009', 'tes', NULL, 1, NULL, '2025-12-07 11:07:13'),
(17, 'LPJ-0009', NULL, 'tes halo', 0, 'Tes', '2025-12-07 11:07:21'),
(18, 'LPJ-0009', 'hai', NULL, 1, NULL, '2025-12-07 11:07:28'),
(19, 'LPJ-0018', 'P', NULL, 1, NULL, '2026-05-19 12:07:36'),
(20, 'LPJ-0018', 'P', NULL, 1, NULL, '2026-05-19 12:07:45'),
(21, 'LPJ-0018', 'P', NULL, 1, NULL, '2026-05-19 12:08:44'),
(22, 'LPJ-0018', 'P', NULL, 1, NULL, '2026-05-19 12:12:54');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `laporan`
--

CREATE TABLE `laporan` (
  `id` int NOT NULL,
  `id_laporan` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `id_chat` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `nama` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `nomor_hp` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `jenis_pengaduan` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `deskripsi` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `gambar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `latitude` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `longitude` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `waktu` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Masuk',
  `alasan` text COLLATE utf8mb4_general_ci,
  `foto` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `is_connected` tinyint(1) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `laporan`
--

INSERT INTO `laporan` (`id`, `id_laporan`, `id_chat`, `nama`, `nomor_hp`, `jenis_pengaduan`, `deskripsi`, `gambar`, `latitude`, `longitude`, `waktu`, `status`, `alasan`, `foto`, `is_connected`) VALUES
(8, 'LPJ-0008', '7752835457271@lid', 'Alif Fahzlian', '0895322074122', 'Lampu', 'Mati', 'uploads/1764993802727_7752835457271_lid.jpg', '-6.8361801', '107.5518807', '2025-12-06 04:04:37', 'Selesai', NULL, '1765114938_pngegg.png', 0),
(9, 'LPJ-0009', '7752835457271@lid', 'Rizal', '0895322074122', 'Tiang Rubuh', 'Kejalan', 'uploads/1765078927758_7752835457271_lid.jpg', '-6.8361785', '107.5518817', '2025-12-07 03:42:24', 'Selesai', NULL, '1765108081_logoDishub.png', 0),
(10, 'LPJ-0010', '146157770657935@lid', 'Abdul Aziz', '08111888000', 'Lampu Jalan Mati', 'Lampu Jalan Mati', 'uploads/1778834336398_146157770657935_lid.jpg', '-6.9586272', '109.1412617', '2026-05-15 08:39:25', 'Tidak Terselesaikan', 'cek', NULL, 0),
(11, 'LPJ-0011', '146157770657935@lid', 'Siska', '0', 'Lampu Jalan Mati', '-', 'uploads/1778836503105_146157770657935_lid.jpg', '-6.9586281', '109.1412879', '2026-05-15 09:15:16', 'Tidak Terselesaikan', 'Butuh izin', NULL, 0),
(12, 'LPJ-0012', '146157770657935@lid', 'Siska', '0', 'Lampu Jalan Mati', '-', 'uploads/1778838815794_146157770657935_lid.jpg', '-6.9586283', '109.1412817', '2026-05-15 09:53:47', 'Selesai', NULL, NULL, 0),
(13, 'LPJ-0013', '169840807518408@lid', 'Abdul Ajiz', '085xxxx', 'Lampu Jalan Mati.', 'Lampu jalan mati sejak kemarin.', 'uploads/1778914970375_169840807518408_lid.jpg', '-6.9309191', '109.1371453', '2026-05-16 07:05:51', 'Selesai', NULL, '1778915772_ChatGPT Image May 16, 2026, 12_03_46 PM.png', 0),
(14, 'LPJ-0014', '169840807518408@lid', 'Siska', '0', 'Lampu Jalan Mati', '-', 'uploads/1778915954995_169840807518408_lid.jpg', '-6.9309187', '109.1371429', '2026-05-16 07:19:23', 'Selesai', NULL, '1778915987_ChatGPT Image May 15, 2026, 10_44_25 PM (1).png', 0),
(15, 'LPJ-0015', '169840807518408@lid', 'Siska', '0', 'Lampu Jalan Mati', '-', 'uploads/1778916117618_169840807518408_lid.jpg', '-6.9309182', '109.1371509', '2026-05-16 07:22:03', 'Selesai', NULL, '1778916159_ChatGPT Image May 15, 2026, 10_44_25 PM (1).png', 0),
(16, 'LPJ-0016', '169840807518408@lid', 'Siska', '0', 'Lampu Jalan Mati', '-', 'uploads/1778916399009_169840807518408_lid.jpg', '-6.9309205', '109.1371532', '2026-05-16 07:26:45', 'Selesai', NULL, '1778916430_ChatGPT Image May 15, 2026, 10_44_25 PM (1).png', 0),
(17, 'LPJ-0017', '169840807518408@lid', 'Budi Setiawan', '08561153221', 'Lampu Jalan Mati', 'Lampu Jalan Mati Sejak Kemarin.', 'uploads/1778918598350_169840807518408_lid.jpg', '-6.9309417', '109.1371183', '2026-05-16 08:03:35', 'Selesai', NULL, '1778918692_ChatGPT Image May 16, 2026, 12_03_46 PM.png', 0),
(18, 'LPJ-0018', '169840807518408@lid', 'Siska', '085xxxx', 'Lampu Jalan Mati', '-', 'uploads/1778920125685_169840807518408_lid.jpg', '-6.9309202', '109.1371499', '2026-05-16 08:29:01', 'Selesai', NULL, '1778920177_ChatGPT Image May 15, 2026, 10_44_25 PM (1).png', 0);

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('cwH5Wpnq2JsLXB8gcxoaVyfdq3Ls87Wp00ioTkEs', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiOVFhNFJYQWJMbjRhemJXUG8zWlh5RU5QQUtwT3ppMHloR0JiMVdsRSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9wZW5nYWR1YW4vOCI7czo1OiJyb3V0ZSI7czoxNDoicGVuZ2FkdWFuLnNob3ciO31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', 1765114941),
('dBWYKCo2xdkTbPSStntct4NhLeVHxBL91CHbWe8A', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36 Edg/148.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiTUh3dzJEOGIwSFY1RUZQN205Mk1rRHRPeWZ6Mzh2Y3VZY25HU015UiI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6NDtzOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czoxODA6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9wZW5nYWR1YW4/c3RhdHVzJTVCMCU1RD1NYXN1ayZzdGF0dXMlNUIxJTVEPVByb3NlcyZzdGF0dXMlNUIyJTVEPVNlbGVzYWkmc3RhdHVzJTVCMyU1RD1UaWRhayUyMFRlcnNlbGVzYWlrYW4mdGFuZ2dhbF9kYXJpPTIwMjYtMDUtMDEmdGFuZ2dhbF9zYW1wYWk9MjAyNi0wNS0xNyI7czo1OiJyb3V0ZSI7czo5OiJwZW5nYWR1YW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1778989799),
('KyqKqVivd2WkWOPhFykrdon9lgQUJKeDAQCxBjPs', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36 Edg/148.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiTlFVZVpRd1VnNXFsdTZOOFFqRGh5M3RwRDcyaFZueERzUlZSYjZxdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9kYXNoYm9hcmQiO3M6NToicm91dGUiO3M6OToiZGFzaGJvYXJkIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6NDt9', 1779167321),
('LOiGWoCxSSUyxSY4T4kYOinCH4jcmFpC3jMtDdSk', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36 Edg/148.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoic2NjRWZTMGhKMlY4NFdvNEVLUml0djFXQ25jSEh1dXh0Mk44SEpTNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzQ6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9wZW5nYWR1YW4vMTgiO3M6NToicm91dGUiO3M6MTQ6InBlbmdhZHVhbi5zaG93Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6NDt9', 1778920179),
('nWwvNCjG2EhVwPbI2iFr2yyT0NiEfkwoDISfo4xv', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36 Edg/142.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiQzVtS2V3OTZSMU9adkk3YWFwcktreFJITUlENzdYMXBzenpoczlINCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9wZW5nYWR1YW4vOSI7czo1OiJyb3V0ZSI7czoxNDoicGVuZ2FkdWFuLnNob3ciO31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', 1765080442),
('o3K89uXiyATASFnte69T6HsfhatNe9SfX4ef7Hjt', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36 Edg/148.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiMnJjUFdNWmc3SElVRGJlZFRvdXY2c2c4NkRQNWw2UFdXQUhQc1FDbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9wZW5nYWR1YW4iO3M6NToicm91dGUiO3M6OToicGVuZ2FkdWFuIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6NDt9', 1778773739),
('qgjCnJR6RQOBM2zCJSdu0Qf3Xg2xKye7PcjIJ0jg', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36 Edg/142.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoicG1lQW1Mc05tc1FJelI1RGxGVlZGb21NZ1BkaDJEeDVES0hJZWpNSSI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MjtzOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czo0MjoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL3BlbmdhZHVhbi9wcmludC1odG1sIjtzOjU6InJvdXRlIjtzOjE0OiJwZW5nYWR1YW4uc2hvdyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1765030633),
('S5KpAnIhO33BKFMzTtL66pknRmNrhr5a5lBjZHQQ', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36 Edg/148.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiZU9DN3MwdWhtSkhPdjlzdGg2UlVjc3BmZUh5MXpla3dEUVZaY3JPdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9kYXNoYm9hcmQiO3M6NToicm91dGUiO3M6OToiZGFzaGJvYXJkIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6NDt9', 1778837766),
('TjILSqNskjzoLWwNJH1Nprt1qAGNR6rP4DVXbAnt', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiVERpc3ZpRTR2VGs0TFVWYnp5S2NmSFJDd29VdkI1eHp3MnZyelUwWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTQ0OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvcGVuZ2FkdWFuP3N0YXR1cyU1QjAlNUQ9TWFzdWsmc3RhdHVzJTVCMSU1RD1Qcm9zZXMmc3RhdHVzJTVCMiU1RD1TZWxlc2FpJnRhbmdnYWxfZGFyaT0yMDI1LTEyLTA2JnRhbmdnYWxfc2FtcGFpPTIwMjUtMTItMDciO3M6NToicm91dGUiO3M6OToicGVuZ2FkdWFuIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6Mjt9', 1765108984);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Tes', 'tes@gmail.com', '$2y$12$BnyMub9b56ZCybBdTIZyaOZPAUmPJ/.iQ7hD413Ag0oIquKQexYl6', 'U7QNVBjzlGOQmsqVUX7P5h6WIp4qIahMQzKr8rNJXDxEUAl5CMROe69kKeM2', '2025-12-04 05:25:54', '2025-12-04 05:25:54'),
(2, 'Alif', 'alif@gmail.com', '$2y$12$x7A8VlMnwLP9AY8vHmyIp.8ym4u3USiet76IRV8k4BvKp/gZr2pka', 'Fa7NCxhQGTWLFClDXww0lKwzeYYJueRqsbMXWivN39nM2z6smWjd1fx0BKAh', '2025-12-04 05:28:22', '2025-12-04 05:28:22'),
(3, 'rizal', 'rizal@gmail.com', '$2y$12$uQvCpU/bv9FoyO7ZSyuat.3UmBmwtAmDDvEUKJe2WaEAV4HNZ629W', 'XIHN7mm58pJUOajuqw2OVs90iz8SxwjAddT2ESiGuBD6y54XXJ6oTYhj7tMB', '2025-12-06 20:50:03', '2025-12-06 20:50:03'),
(4, 'Testt', 'test@gmail.com', '$2y$12$jtV4hFDI1gumiCG3pidrJ.PSRk7rIFrwqJtWa/jlI76Z4u2GU0Riq', '5CMH2cVksB3uWP1jqGquSO05r0KBSa99Tc9OdUgsEAxJCwbybEqosKap342Q', '2026-05-14 07:54:30', '2026-05-14 07:54:30');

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
-- Indexes for table `history_chat`
--
ALTER TABLE `history_chat`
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
-- Indexes for table `laporan`
--
ALTER TABLE `laporan`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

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
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `history_chat`
--
ALTER TABLE `history_chat`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `laporan`
--
ALTER TABLE `laporan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
