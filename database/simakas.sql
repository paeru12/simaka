-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 09, 2026 at 08:22 AM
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
-- Database: `simakas`
--

-- --------------------------------------------------------

--
-- Table structure for table `absensis`
--

CREATE TABLE `absensis` (
  `id` varchar(36) NOT NULL,
  `jadwal_id` varchar(36) NOT NULL,
  `mapel_id` varchar(36) NOT NULL,
  `guru_id` varchar(36) NOT NULL,
  `tanggal` date NOT NULL,
  `jam_absen` time DEFAULT NULL,
  `status` enum('Hadir','Izin','Sakit','Alpha','Terlambat') NOT NULL,
  `keterangan` text DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `absensis`
--

INSERT INTO `absensis` (`id`, `jadwal_id`, `mapel_id`, `guru_id`, `tanggal`, `jam_absen`, `status`, `keterangan`, `foto`, `created_at`, `updated_at`) VALUES
('015ee19e-0c26-4626-baef-36fc8c340b79', 'd05218be-a1e9-43b6-9e14-24657e500d58', '72d2e65b-067a-48c0-8e46-5854e0569462', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2026-07-12', '21:04:46', 'Hadir', NULL, 'uploads/bukti/1783865086_6a539efecc8bc.webp', '2026-07-12 14:04:46', '2026-07-12 14:04:46'),
('0172339e-a753-484a-8732-d05e97b6c61f', '9eee109e-68c1-432b-8672-01a6167509dd', '222b8c19-9689-4dc2-b886-792308c8f950', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2026-08-14', '09:26:44', 'Hadir', NULL, 'uploads/bukti/1786674412_6a7e7cec0fdd8.webp', '2026-08-14 02:26:52', '2026-08-14 02:26:52'),
('19f0d9b5-8d7a-47a9-a9e3-8c6b393131d7', '5473c067-3fe2-4a63-b874-4e5ae8a02a0e', '222b8c19-9689-4dc2-b886-792308c8f950', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2025-09-27', '13:30:32', 'Hadir', NULL, 'uploads/bukti/1758954632_68d78488cdf06.webp', '2025-09-27 06:30:32', '2025-09-27 06:30:32'),
('39c9b8ed-233a-42d1-bed2-3ab729829fa8', 'd05218be-a1e9-43b6-9e14-24657e500d58', '72d2e65b-067a-48c0-8e46-5854e0569462', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2025-09-27', '16:44:23', 'Hadir', NULL, 'uploads/bukti/1758966263_68d7b1f7579f0.webp', '2025-09-27 09:44:23', '2025-09-27 09:44:23'),
('3a3ab151-b3fb-496d-a3bb-7729a98a3012', 'd05218be-a1e9-43b6-9e14-24657e500d58', '72d2e65b-067a-48c0-8e46-5854e0569462', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2026-06-27', '20:48:05', 'Alpha', 'Tidak hadir sesuai jadwal, Alpha otomatis oleh sistem', 'assets/img/blank.jpg', '2026-06-27 13:48:05', '2026-06-27 13:48:05'),
('4c93bfc7-6dab-462a-9063-8f92da9a5344', '5473c067-3fe2-4a63-b874-4e5ae8a02a0e', '222b8c19-9689-4dc2-b886-792308c8f950', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2025-10-01', '15:53:09', 'Hadir', NULL, 'uploads/bukti/1759308795_68dcebfbeacb2.webp', '2025-10-01 08:53:19', '2025-10-01 08:53:19'),
('4f23580e-f41f-4a13-8b47-f3bc7ebd4263', 'd05218be-a1e9-43b6-9e14-24657e500d58', '72d2e65b-067a-48c0-8e46-5854e0569462', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2026-06-16', '20:57:25', 'Hadir', NULL, 'uploads/bukti/1781618245_6a3156454f19a.webp', '2026-06-16 13:57:25', '2026-06-16 13:57:25'),
('51a729d4-3eda-453f-b474-f03c07fadcda', 'd05218be-a1e9-43b6-9e14-24657e500d58', '72d2e65b-067a-48c0-8e46-5854e0569462', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2025-10-05', '11:39:59', 'Hadir', NULL, 'uploads/bukti/1759639204_68e1f6a4ceb80.webp', '2025-10-05 04:40:05', '2025-10-05 04:40:05'),
('53b6f37b-2e24-4f71-a933-f5f0ff0a29e1', 'd05218be-a1e9-43b6-9e14-24657e500d58', '72d2e65b-067a-48c0-8e46-5854e0569462', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2025-10-19', '14:40:02', 'Alpha', 'Tidak hadir, otomatis alpha oleh sistem', 'assets/img/blank.jpg', '2025-10-19 07:40:06', '2025-10-19 07:40:06'),
('5c4073ab-2feb-4fd6-8dc8-cac44eceb05b', 'd05218be-a1e9-43b6-9e14-24657e500d58', '72d2e65b-067a-48c0-8e46-5854e0569462', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2025-11-02', '14:20:03', 'Alpha', 'Tidak hadir, otomatis alpha oleh sistem', 'assets/img/blank.jpg', '2025-11-02 07:20:06', '2025-11-02 07:20:06'),
('64053c55-4d3e-41ec-85e9-bf51279fc9aa', '5473c067-3fe2-4a63-b874-4e5ae8a02a0e', '222b8c19-9689-4dc2-b886-792308c8f950', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2025-10-22', '21:40:01', 'Alpha', 'Tidak hadir, otomatis alpha oleh sistem', 'assets/img/blank.jpg', '2025-10-22 14:40:05', '2025-10-22 14:40:05'),
('6baca022-dd3e-418f-aa91-196e83f02ba5', 'e71b0eb3-41eb-4bca-a552-1baba88217fd', '222b8c19-9689-4dc2-b886-792308c8f950', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2026-06-30', '18:48:44', 'Hadir', NULL, 'uploads/bukti/1782820128_6a43ad209975a.webp', '2026-06-30 11:48:48', '2026-06-30 11:48:48'),
('74696dd5-0041-45ec-b3b6-9c81b6b3964e', '8c5be31b-ed25-4c84-af47-73b01fc2194f', '34efa3d6-69f3-4807-a240-528609733f4b', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2026-07-09', '16:33:59', 'Hadir', NULL, 'uploads/bukti/1783589640_6a4f6b0813f1f.webp', '2026-07-09 09:34:00', '2026-07-09 09:34:00'),
('802e6311-5cf1-4ea0-b561-fe6b695a241b', 'd05218be-a1e9-43b6-9e14-24657e500d58', '72d2e65b-067a-48c0-8e46-5854e0569462', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2026-07-19', '21:07:00', 'Sakit', 'cek kesehatan', 'uploads/bukti/1783865225_6a539f8997b39.webp', '2026-07-12 14:07:05', '2026-07-12 14:07:05'),
('8379bfa9-130a-49a1-9fd4-7e43b521befa', 'e71b0eb3-41eb-4bca-a552-1baba88217fd', '222b8c19-9689-4dc2-b886-792308c8f950', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2026-07-07', '13:37:00', 'Izin', 'hbjhb', 'uploads/bukti/1783147037_6a48aa1d4a08c.webp', '2026-07-04 06:37:19', '2026-07-04 06:37:19'),
('94f40886-cf8f-437f-be86-4564795a8fdb', 'e71b0eb3-41eb-4bca-a552-1baba88217fd', '222b8c19-9689-4dc2-b886-792308c8f950', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2026-07-12', '14:27:41', 'Hadir', NULL, 'uploads/bukti/1783841265_6a5341f1aa631.webp', '2026-07-12 07:27:45', '2026-07-12 07:27:45'),
('bd8e7e60-11bf-4ce3-ad7d-5bf13a81d095', 'd05218be-a1e9-43b6-9e14-24657e500d58', '72d2e65b-067a-48c0-8e46-5854e0569462', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2026-06-14', '16:12:25', 'Hadir', NULL, 'uploads/bukti/1781428345_6a2e70792ad8c.webp', '2026-06-14 09:12:25', '2026-06-14 09:12:25'),
('d6bb5bc6-6fe5-4750-8927-39bcc123fe18', '5473c067-3fe2-4a63-b874-4e5ae8a02a0e', '222b8c19-9689-4dc2-b886-792308c8f950', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2025-10-08', '14:10:01', 'Alpha', 'Tidak hadir, otomatis alpha oleh sistem', 'assets/img/blank.jpg', '2025-10-08 07:10:01', '2025-10-08 07:10:01'),
('d79c61b4-4bf4-4c2d-bb74-271ca157cc25', '8c5be31b-ed25-4c84-af47-73b01fc2194f', '34efa3d6-69f3-4807-a240-528609733f4b', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2026-07-19', '21:06:00', 'Izin', 'pertemuan guru', 'uploads/bukti/1783865169_6a539f51cce96.webp', '2026-07-12 14:06:09', '2026-07-12 14:06:09'),
('fc4e5984-337f-4e94-a654-6057c4a6450c', 'd05218be-a1e9-43b6-9e14-24657e500d58', '72d2e65b-067a-48c0-8e46-5854e0569462', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2025-10-26', '15:00:02', 'Alpha', 'Tidak hadir, otomatis alpha oleh sistem', 'assets/img/blank.jpg', '2025-10-26 08:00:05', '2025-10-26 08:00:05');

-- --------------------------------------------------------

--
-- Table structure for table `absensi_harians`
--

CREATE TABLE `absensi_harians` (
  `id` varchar(36) NOT NULL,
  `guru_id` varchar(36) NOT NULL,
  `tanggal` date NOT NULL,
  `jam_datang` time DEFAULT NULL,
  `jam_pulang` time DEFAULT NULL,
  `status` enum('Hadir','Terlambat','Alpha','Izin','Sakit') NOT NULL DEFAULT 'Hadir',
  `foto` varchar(255) DEFAULT NULL,
  `lokasi` varchar(255) DEFAULT NULL,
  `keterangan` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `absensi_harians`
--

INSERT INTO `absensi_harians` (`id`, `guru_id`, `tanggal`, `jam_datang`, `jam_pulang`, `status`, `foto`, `lokasi`, `keterangan`, `created_at`, `updated_at`) VALUES
('0ef19a47-9a91-4df2-8269-0886c1e38cb9', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2026-08-14', '09:23:30', NULL, 'Hadir', 'uploads/absensi_harian/1786674211_6a7e7c2302b8a.jpg', NULL, NULL, '2026-08-14 02:23:34', '2026-08-14 02:23:34'),
('1098d8fb-0ed7-41ca-a725-e0fe7827e898', 'a0173faf-74ee-4083-8198-e97dcfe7fe61', '2026-06-27', NULL, NULL, 'Alpha', 'assets/img/blank.jpg', NULL, 'Tidak absen hari ini, otomatis Alpha oleh sistem', '2026-06-27 13:47:36', '2026-06-27 13:47:36'),
('1520bc3a-36ad-4af8-9125-2e28c3787cf8', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2026-07-12', '20:42:24', NULL, 'Hadir', 'uploads/absensi_harian/1783863744_6a5399c0979bc.jpg', NULL, NULL, '2026-07-12 13:42:24', '2026-07-12 13:42:24'),
('23650229-946e-40f2-a016-3fca3aabf3c4', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2026-06-16', '20:50:58', NULL, 'Hadir', 'uploads/absensi_harian/1781617858_6a3154c27d43d.jpg', NULL, NULL, '2026-06-16 13:50:58', '2026-06-16 13:50:58'),
('4b39de6f-481e-4ea1-a6a5-17ee58d069d0', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2026-07-07', '14:39:04', NULL, 'Hadir', 'uploads/absensi_harian/1783409944_6a4cad18c475c.jpg', NULL, NULL, '2026-07-07 07:39:06', '2026-07-07 07:39:06'),
('55a5c5cc-a62d-4b7a-a13b-ab6d98b892cf', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2026-06-18', '15:16:02', NULL, 'Hadir', 'uploads/absensi_harian/1781770562_6a33a942052a1.jpg', NULL, NULL, '2026-06-18 08:16:03', '2026-06-18 08:16:03'),
('633daa77-f6f1-4758-8965-249b949bb3b7', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2026-07-14', NULL, NULL, 'Izin', 'uploads/absensi_harian/1783863870_6a539a3ed2782.webp', NULL, 'pertemuan guru se kabupaten', '2026-07-12 13:44:30', '2026-07-12 13:44:30'),
('647639b1-71bc-4142-8d6b-e009f431dbc6', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2026-06-14', '15:58:31', '16:28:25', 'Hadir', 'uploads/absensi_harian/1781427511_6a2e6d37cb4b5.jpg', NULL, NULL, '2026-06-14 08:58:31', '2026-06-14 09:28:25'),
('8253df91-93aa-4f81-bac8-1489d2052e99', '59bdfbd6-f911-4118-b84c-a2a3dbc135b1', '2025-10-04', '16:13:32', '16:18:37', 'Hadir', 'uploads/absensi_harian/1759569212_68e0e53cbe1e9.jpg', '-8.08938380181674,112.58669050308528', NULL, '2025-10-04 09:13:32', '2025-10-04 09:18:37'),
('8a5a24d7-15d1-4cdc-bf7e-76312629bcf5', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2026-07-13', NULL, NULL, 'Sakit', 'uploads/absensi_harian/1783863816_6a539a08e3ecc.webp', NULL, 'sakit perut', '2026-07-12 13:43:36', '2026-07-12 13:43:36'),
('a0ff6c1b-7d53-4449-a549-0b7b10b6837e', '59bdfbd6-f911-4118-b84c-a2a3dbc135b1', '2026-07-12', '14:06:11', '20:31:01', 'Hadir', 'uploads/absensi_harian/1783839971_6a533ce3c3221.jpg', NULL, NULL, '2026-07-12 07:06:15', '2026-07-12 13:31:01'),
('baf12a37-7c7b-4441-8e83-c398ed10b760', '59bdfbd6-f911-4118-b84c-a2a3dbc135b1', '2025-10-05', '11:30:40', '20:56:57', 'Hadir', 'uploads/absensi_harian/1759638640_68e1f47046491.jpg', '-8.025602,112.524475', NULL, '2025-10-05 04:30:40', '2025-10-05 13:56:57'),
('c0574815-445f-40d1-98b9-6d0084ce39e9', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2026-06-30', '18:53:05', NULL, 'Hadir', 'uploads/absensi_harian/1782820385_6a43ae21340b6.jpg', NULL, NULL, '2026-06-30 11:53:05', '2026-06-30 11:53:05'),
('c0bcad0b-eab2-4125-b386-4d6aed3d1312', '59bdfbd6-f911-4118-b84c-a2a3dbc135b1', '2026-07-16', '15:18:04', NULL, 'Hadir', 'uploads/absensi_harian/1784189884_6a5893bc39961.jpg', NULL, NULL, '2026-07-16 08:18:04', '2026-07-16 08:18:04'),
('e6bc783f-fbd7-4922-9b40-f5c089e6b296', '59bdfbd6-f911-4118-b84c-a2a3dbc135b1', '2026-06-27', NULL, NULL, 'Alpha', 'assets/img/blank.jpg', NULL, 'Tidak absen hari ini, otomatis Alpha oleh sistem', '2026-06-27 13:47:36', '2026-06-27 13:47:36'),
('f19dd13b-7dd7-4b9c-9295-00f20666e229', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2026-07-09', '16:30:06', NULL, 'Hadir', 'uploads/absensi_harian/1783589406_6a4f6a1ee7d8f.jpg', NULL, NULL, '2026-07-09 09:30:07', '2026-07-09 09:30:07'),
('f3269d06-effb-4c93-8a3d-f525b1739731', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2025-10-10', '12:55:44', NULL, 'Hadir', 'uploads/absensi_harian/1760075744_68e89fe0a2c4b.jpg', '-8.016499,112.625801', NULL, '2025-10-10 05:55:47', '2025-10-10 05:55:47'),
('f78db9bf-a730-4629-8eb5-a88a3eb628f3', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '2026-06-27', NULL, NULL, 'Izin', 'uploads/absensi_harian/1782567165_6a3fd0fd103dd.webp', NULL, 'hvjhvb', '2026-06-27 13:32:45', '2026-06-27 13:32:45');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-laravel:pulse:Laravel\\Pulse\\Livewire\\Cache:all:1_hour', 'a:3:{i:0;O:8:\"stdClass\":2:{s:4:\"hits\";i:0;s:6:\"misses\";s:6:\"147.00\";}i:1;d:1.8448;i:2;s:19:\"2026-07-16 08:23:21\";}', 1784190206),
('laravel-cache-laravel:pulse:Laravel\\Pulse\\Livewire\\Cache:all:6_hours', 'a:3:{i:0;O:8:\"stdClass\":2:{s:4:\"hits\";i:0;s:6:\"misses\";s:6:\"113.00\";}i:1;d:1.5561;i:2;s:19:\"2026-07-16 08:21:26\";}', 1784190091),
('laravel-cache-laravel:pulse:Laravel\\Pulse\\Livewire\\Cache:keys:1_hour', 'a:3:{i:0;O:29:\"Illuminate\\Support\\Collection\":2:{s:8:\"\0*\0items\";a:1:{i:0;O:8:\"stdClass\":3:{s:3:\"key\";s:36:\"livewire-checksum-failures:127.0.0.1\";s:4:\"hits\";i:0;s:6:\"misses\";s:6:\"147.00\";}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}i:1;d:2.3527;i:2;s:19:\"2026-07-16 08:23:21\";}', 1784190206),
('laravel-cache-laravel:pulse:Laravel\\Pulse\\Livewire\\Cache:keys:6_hours', 'a:3:{i:0;O:29:\"Illuminate\\Support\\Collection\":2:{s:8:\"\0*\0items\";a:1:{i:0;O:8:\"stdClass\":3:{s:3:\"key\";s:36:\"livewire-checksum-failures:127.0.0.1\";s:4:\"hits\";i:0;s:6:\"misses\";s:6:\"113.00\";}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}i:1;d:2.0941;i:2;s:19:\"2026-07-16 08:21:26\";}', 1784190091),
('laravel-cache-laravel:pulse:Laravel\\Pulse\\Livewire\\Exceptions:count:1_hour', 'a:3:{i:0;O:29:\"Illuminate\\Support\\Collection\":2:{s:8:\"\0*\0items\";a:0:{}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}i:1;d:2.5114;i:2;s:19:\"2026-07-16 08:23:21\";}', 1784190206),
('laravel-cache-laravel:pulse:Laravel\\Pulse\\Livewire\\Exceptions:count:6_hours', 'a:3:{i:0;O:29:\"Illuminate\\Support\\Collection\":2:{s:8:\"\0*\0items\";a:0:{}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}i:1;d:3.6396;i:2;s:19:\"2026-07-16 08:21:30\";}', 1784190095),
('laravel-cache-laravel:pulse:Laravel\\Pulse\\Livewire\\Queues::1_hour', 'a:3:{i:0;O:29:\"Illuminate\\Support\\Collection\":2:{s:8:\"\0*\0items\";a:0:{}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}i:1;d:4.6769;i:2;s:19:\"2026-07-16 08:23:21\";}', 1784190206),
('laravel-cache-laravel:pulse:Laravel\\Pulse\\Livewire\\Queues::6_hours', 'a:3:{i:0;O:29:\"Illuminate\\Support\\Collection\":2:{s:8:\"\0*\0items\";a:0:{}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}i:1;d:3.4873;i:2;s:19:\"2026-07-16 08:21:26\";}', 1784190091),
('laravel-cache-laravel:pulse:Laravel\\Pulse\\Livewire\\Servers::1_hour', 'a:3:{i:0;O:29:\"Illuminate\\Support\\Collection\":2:{s:8:\"\0*\0items\";a:0:{}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}i:1;d:2.7454;i:2;s:19:\"2026-07-16 08:23:21\";}', 1784190206),
('laravel-cache-laravel:pulse:Laravel\\Pulse\\Livewire\\Servers::6_hours', 'a:3:{i:0;O:29:\"Illuminate\\Support\\Collection\":2:{s:8:\"\0*\0items\";a:0:{}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}i:1;d:3.0343;i:2;s:19:\"2026-07-16 08:21:26\";}', 1784190091),
('laravel-cache-laravel:pulse:Laravel\\Pulse\\Livewire\\SlowJobs:slowest:1_hour', 'a:3:{i:0;O:29:\"Illuminate\\Support\\Collection\":2:{s:8:\"\0*\0items\";a:0:{}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}i:1;d:1.9994;i:2;s:19:\"2026-07-16 08:23:21\";}', 1784190206),
('laravel-cache-laravel:pulse:Laravel\\Pulse\\Livewire\\SlowJobs:slowest:6_hours', 'a:3:{i:0;O:29:\"Illuminate\\Support\\Collection\":2:{s:8:\"\0*\0items\";a:0:{}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}i:1;d:3.4242;i:2;s:19:\"2026-07-16 08:21:30\";}', 1784190095),
('laravel-cache-laravel:pulse:Laravel\\Pulse\\Livewire\\SlowOutgoingRequests:slowest:1_hour', 'a:3:{i:0;O:29:\"Illuminate\\Support\\Collection\":2:{s:8:\"\0*\0items\";a:0:{}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}i:1;d:1.9871;i:2;s:19:\"2026-07-16 08:23:21\";}', 1784190206),
('laravel-cache-laravel:pulse:Laravel\\Pulse\\Livewire\\SlowOutgoingRequests:slowest:6_hours', 'a:3:{i:0;O:29:\"Illuminate\\Support\\Collection\":2:{s:8:\"\0*\0items\";a:0:{}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}i:1;d:3.1255;i:2;s:19:\"2026-07-16 08:21:30\";}', 1784190095),
('laravel-cache-laravel:pulse:Laravel\\Pulse\\Livewire\\SlowQueries:slowest:1_hour', 'a:3:{i:0;O:29:\"Illuminate\\Support\\Collection\":2:{s:8:\"\0*\0items\";a:0:{}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}i:1;d:2.9424;i:2;s:19:\"2026-07-16 08:23:21\";}', 1784190206),
('laravel-cache-laravel:pulse:Laravel\\Pulse\\Livewire\\SlowQueries:slowest:6_hours', 'a:3:{i:0;O:29:\"Illuminate\\Support\\Collection\":2:{s:8:\"\0*\0items\";a:0:{}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}i:1;d:2.0531;i:2;s:19:\"2026-07-16 08:21:26\";}', 1784190091),
('laravel-cache-laravel:pulse:Laravel\\Pulse\\Livewire\\SlowRequests:count:1_hour', 'a:3:{i:0;O:29:\"Illuminate\\Support\\Collection\":2:{s:8:\"\0*\0items\";a:3:{i:0;O:8:\"stdClass\":6:{s:3:\"uri\";s:1:\"/\";s:6:\"method\";s:3:\"GET\";s:6:\"action\";s:42:\"App\\Http\\Controllers\\IndexController@index\";s:5:\"count\";s:4:\"1.00\";s:7:\"slowest\";s:7:\"1817.00\";s:9:\"threshold\";i:1000;}i:1;O:8:\"stdClass\":6:{s:3:\"uri\";s:14:\"/absensi-mapel\";s:6:\"method\";s:3:\"GET\";s:6:\"action\";s:44:\"App\\Http\\Controllers\\absensiController@index\";s:5:\"count\";s:4:\"1.00\";s:7:\"slowest\";s:7:\"1246.00\";s:9:\"threshold\";i:1000;}i:2;O:8:\"stdClass\":6:{s:3:\"uri\";s:15:\"/absensi-harian\";s:6:\"method\";s:3:\"GET\";s:6:\"action\";s:50:\"App\\Http\\Controllers\\AbsensiHarianController@index\";s:5:\"count\";s:4:\"1.00\";s:7:\"slowest\";s:7:\"1035.00\";s:9:\"threshold\";i:1000;}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}i:1;d:5.0738;i:2;s:19:\"2026-07-16 08:19:24\";}', 1784189969),
('laravel-cache-laravel:pulse:Laravel\\Pulse\\Livewire\\SlowRequests:slowest:1_hour', 'a:3:{i:0;O:29:\"Illuminate\\Support\\Collection\":2:{s:8:\"\0*\0items\";a:3:{i:0;O:8:\"stdClass\":6:{s:3:\"uri\";s:1:\"/\";s:6:\"method\";s:3:\"GET\";s:6:\"action\";s:42:\"App\\Http\\Controllers\\IndexController@index\";s:5:\"count\";s:4:\"1.00\";s:7:\"slowest\";s:7:\"1817.00\";s:9:\"threshold\";i:1000;}i:1;O:8:\"stdClass\":6:{s:3:\"uri\";s:14:\"/absensi-mapel\";s:6:\"method\";s:3:\"GET\";s:6:\"action\";s:44:\"App\\Http\\Controllers\\absensiController@index\";s:5:\"count\";s:4:\"1.00\";s:7:\"slowest\";s:7:\"1246.00\";s:9:\"threshold\";i:1000;}i:2;O:8:\"stdClass\":6:{s:3:\"uri\";s:15:\"/absensi-harian\";s:6:\"method\";s:3:\"GET\";s:6:\"action\";s:50:\"App\\Http\\Controllers\\AbsensiHarianController@index\";s:5:\"count\";s:4:\"1.00\";s:7:\"slowest\";s:7:\"1035.00\";s:9:\"threshold\";i:1000;}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}i:1;d:2.4539;i:2;s:19:\"2026-07-16 08:23:21\";}', 1784190206),
('laravel-cache-laravel:pulse:Laravel\\Pulse\\Livewire\\SlowRequests:slowest:6_hours', 'a:3:{i:0;O:29:\"Illuminate\\Support\\Collection\":2:{s:8:\"\0*\0items\";a:3:{i:0;O:8:\"stdClass\":6:{s:3:\"uri\";s:1:\"/\";s:6:\"method\";s:3:\"GET\";s:6:\"action\";s:42:\"App\\Http\\Controllers\\IndexController@index\";s:5:\"count\";s:4:\"1.00\";s:7:\"slowest\";s:7:\"1817.00\";s:9:\"threshold\";i:1000;}i:1;O:8:\"stdClass\":6:{s:3:\"uri\";s:14:\"/absensi-mapel\";s:6:\"method\";s:3:\"GET\";s:6:\"action\";s:44:\"App\\Http\\Controllers\\absensiController@index\";s:5:\"count\";s:4:\"1.00\";s:7:\"slowest\";s:7:\"1246.00\";s:9:\"threshold\";i:1000;}i:2;O:8:\"stdClass\":6:{s:3:\"uri\";s:15:\"/absensi-harian\";s:6:\"method\";s:3:\"GET\";s:6:\"action\";s:50:\"App\\Http\\Controllers\\AbsensiHarianController@index\";s:5:\"count\";s:4:\"1.00\";s:7:\"slowest\";s:7:\"1035.00\";s:9:\"threshold\";i:1000;}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}i:1;d:2.465;i:2;s:19:\"2026-07-16 08:21:30\";}', 1784190095),
('laravel-cache-laravel:pulse:Laravel\\Pulse\\Livewire\\Usage:jobs:1_hour', 'a:3:{i:0;O:29:\"Illuminate\\Support\\Collection\":2:{s:8:\"\0*\0items\";a:0:{}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}i:1;d:5.3092;i:2;s:19:\"2026-07-16 08:18:25\";}', 1784189910),
('laravel-cache-laravel:pulse:Laravel\\Pulse\\Livewire\\Usage:requests:1_hour', 'a:3:{i:0;O:29:\"Illuminate\\Support\\Collection\":2:{s:8:\"\0*\0items\";a:3:{i:0;O:8:\"stdClass\":3:{s:3:\"key\";s:36:\"34af08e3-b8e3-481a-936e-6dfe46f6fa5d\";s:4:\"user\";O:8:\"stdClass\":3:{s:4:\"name\";s:40:\"ID: 34af08e3-b8e3-481a-936e-6dfe46f6fa5d\";s:5:\"extra\";s:15:\"admin@gmail.com\";s:6:\"avatar\";s:97:\"https://gravatar.com/avatar/7932b2e116b076a54f452848eaabd5857f61bd957fe8a218faf216f24c9885bb?d=mp\";}s:5:\"count\";i:16;}i:1;O:8:\"stdClass\":3:{s:3:\"key\";s:36:\"9a05b6dc-472a-455c-93e0-cfe6146521eb\";s:4:\"user\";O:8:\"stdClass\":3:{s:4:\"name\";s:40:\"ID: 9a05b6dc-472a-455c-93e0-cfe6146521eb\";s:5:\"extra\";s:15:\"guru1@gmail.com\";s:6:\"avatar\";s:97:\"https://gravatar.com/avatar/287dbf028d7a85870dda81cc85a6495679fe91a0a055a3324bbbd87d6256caf7?d=mp\";}s:5:\"count\";i:3;}i:2;O:8:\"stdClass\":3:{s:3:\"key\";s:36:\"02d544a9-9453-409c-9ff3-9395dc6b0daf\";s:4:\"user\";O:8:\"stdClass\":3:{s:4:\"name\";s:40:\"ID: 02d544a9-9453-409c-9ff3-9395dc6b0daf\";s:5:\"extra\";s:14:\"pito@gmail.com\";s:6:\"avatar\";s:97:\"https://gravatar.com/avatar/ff83b27c613d2f6af82ea767a07e82e38c0fbace7c82d08cc35e030ba868f8cc?d=mp\";}s:5:\"count\";i:2;}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}i:1;d:4.3004;i:2;s:19:\"2026-07-16 08:23:21\";}', 1784190206),
('laravel-cache-laravel:pulse:Laravel\\Pulse\\Livewire\\Usage:requests:6_hours', 'a:3:{i:0;O:29:\"Illuminate\\Support\\Collection\":2:{s:8:\"\0*\0items\";a:2:{i:0;O:8:\"stdClass\":3:{s:3:\"key\";s:36:\"34af08e3-b8e3-481a-936e-6dfe46f6fa5d\";s:4:\"user\";O:8:\"stdClass\":3:{s:4:\"name\";s:40:\"ID: 34af08e3-b8e3-481a-936e-6dfe46f6fa5d\";s:5:\"extra\";s:15:\"admin@gmail.com\";s:6:\"avatar\";s:97:\"https://gravatar.com/avatar/7932b2e116b076a54f452848eaabd5857f61bd957fe8a218faf216f24c9885bb?d=mp\";}s:5:\"count\";i:16;}i:1;O:8:\"stdClass\":3:{s:3:\"key\";s:36:\"9a05b6dc-472a-455c-93e0-cfe6146521eb\";s:4:\"user\";O:8:\"stdClass\":3:{s:4:\"name\";s:40:\"ID: 9a05b6dc-472a-455c-93e0-cfe6146521eb\";s:5:\"extra\";s:15:\"guru1@gmail.com\";s:6:\"avatar\";s:97:\"https://gravatar.com/avatar/287dbf028d7a85870dda81cc85a6495679fe91a0a055a3324bbbd87d6256caf7?d=mp\";}s:5:\"count\";i:2;}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}i:1;d:3.675;i:2;s:19:\"2026-07-16 08:21:26\";}', 1784190091),
('laravel-cache-laravel:pulse:Laravel\\Pulse\\Livewire\\Usage:slow_requests:1_hour', 'a:3:{i:0;O:29:\"Illuminate\\Support\\Collection\":2:{s:8:\"\0*\0items\";a:1:{i:0;O:8:\"stdClass\":3:{s:3:\"key\";s:36:\"34af08e3-b8e3-481a-936e-6dfe46f6fa5d\";s:4:\"user\";O:8:\"stdClass\":3:{s:4:\"name\";s:40:\"ID: 34af08e3-b8e3-481a-936e-6dfe46f6fa5d\";s:5:\"extra\";s:15:\"admin@gmail.com\";s:6:\"avatar\";s:97:\"https://gravatar.com/avatar/7932b2e116b076a54f452848eaabd5857f61bd957fe8a218faf216f24c9885bb?d=mp\";}s:5:\"count\";i:1;}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}i:1;d:9.6578;i:2;s:19:\"2026-07-16 08:18:22\";}', 1784189907);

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
-- Table structure for table `gurus`
--

CREATE TABLE `gurus` (
  `id` varchar(36) NOT NULL,
  `jabatan_id` varchar(36) NOT NULL,
  `nik` varchar(50) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `jk` enum('L','P') NOT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `gurus`
--

INSERT INTO `gurus` (`id`, `jabatan_id`, `nik`, `nama`, `jk`, `no_hp`, `foto`, `created_at`, `updated_at`) VALUES
('59bdfbd6-f911-4118-b84c-a2a3dbc135b1', '2b344078-2a25-4ee8-b539-763391512335', '46574', 'dony t', 'L', '0813566565', 'uploads/1757945452_68c81e6c4c0ab.webp', '2025-09-14 03:30:02', '2026-06-30 05:39:43'),
('617049cb-0c66-4530-8f05-733ed168a37c', 'acbb21cd-2ec6-4a27-ab4f-fa952c4140a5', '4234354353453', 'fsda', 'P', '43435435', 'assets/img/blank.jpg', '2026-06-30 05:59:39', '2026-06-30 05:59:39'),
('6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', 'acbb21cd-2ec6-4a27-ab4f-fa952c4140a5', '3625468567123', 'Adriyani S.Pd', 'P', '0813566565', 'uploads/1758965716_68d7afd419838.webp', '2025-09-12 15:06:11', '2025-09-27 09:35:16'),
('a0173faf-74ee-4083-8198-e97dcfe7fe61', 'de25a748-ce98-4e41-9aad-d6fb83552a00', '362546856712', 'andy s', 'L', '0813566565', 'uploads/1757945429_68c81e55e746b.webp', '2025-09-12 14:29:33', '2026-06-30 05:38:31');

-- --------------------------------------------------------

--
-- Table structure for table `hari_liburs`
--

CREATE TABLE `hari_liburs` (
  `id` varchar(36) NOT NULL,
  `nama` varchar(150) NOT NULL,
  `tanggal_mulai` date NOT NULL,
  `tanggal_selesai` date NOT NULL,
  `jenis` enum('NASIONAL','SEKOLAH') NOT NULL,
  `sumber` enum('MANUAL','NAGER') NOT NULL DEFAULT 'MANUAL',
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `hari_liburs`
--

INSERT INTO `hari_liburs` (`id`, `nama`, `tanggal_mulai`, `tanggal_selesai`, `jenis`, `sumber`, `aktif`, `created_at`, `updated_at`) VALUES
('1755f876-a218-478f-a546-ee44e193cb05', 'Hari Raya Natal', '2026-12-25', '2026-12-25', 'NASIONAL', 'NAGER', 1, '2026-06-27 15:09:46', '2026-06-27 15:31:31'),
('1e8e2177-3b58-4068-a93f-26ec351617c1', 'hjgjh', '2026-06-29', '2026-06-29', 'SEKOLAH', 'MANUAL', 1, '2026-06-29 10:37:58', '2026-06-29 10:37:58'),
('3e61c06b-efc7-4a2d-b5b9-35c2009a1e32', 'Paskah', '2026-04-05', '2026-04-05', 'NASIONAL', 'NAGER', 1, '2026-06-27 15:09:46', '2026-06-27 15:09:46'),
('4003f385-40e2-403d-a114-b43a63a98139', 'cdcc 1', '2026-07-02', '2026-07-02', 'SEKOLAH', 'MANUAL', 1, '2026-06-27 15:23:20', '2026-06-27 15:29:09'),
('6254e640-5d0e-47bd-9a38-63f539403268', 'Hari Ulang Tahun Kemerdekaan Republik Indonesia', '2026-08-17', '2026-08-17', 'NASIONAL', 'NAGER', 1, '2026-06-27 15:09:46', '2026-06-27 15:09:46'),
('969e5811-e611-41d5-a011-367234a4a30f', 'test', '2026-07-04', '2026-07-04', 'SEKOLAH', 'MANUAL', 1, '2026-07-03 13:33:05', '2026-07-03 13:33:05'),
('9fe85f90-1d0a-4272-a506-7274b7e1d993', 'Hari Lahir Pancasila', '2026-06-01', '2026-06-01', 'NASIONAL', 'NAGER', 1, '2026-06-27 15:09:46', '2026-06-27 15:09:46'),
('a1635337-e617-4848-8817-99d5f42c8887', 'Wafat Isa Almasih', '2026-04-03', '2026-04-03', 'NASIONAL', 'NAGER', 1, '2026-06-27 15:09:46', '2026-06-27 15:09:46'),
('c367cd02-3042-4597-b843-412ad4ce5875', 'Tahun Baru Masehi', '2026-01-01', '2026-01-01', 'NASIONAL', 'NAGER', 1, '2026-06-27 15:09:46', '2026-06-27 15:09:46'),
('d1b32604-7f64-4d8b-9d9a-c19893562ed8', 'Hari Buruh Internasional', '2026-05-01', '2026-05-01', 'NASIONAL', 'NAGER', 1, '2026-06-27 15:09:46', '2026-06-27 15:09:46'),
('e82c8db6-662e-474e-aa41-8b1e859db2f8', 'Kenaikan Isa Almasih', '2026-05-14', '2026-05-14', 'NASIONAL', 'NAGER', 1, '2026-06-27 15:09:46', '2026-06-27 15:09:46'),
('fdee560a-aa7d-4b30-9d20-a7ee02f5e960', 'bgfb', '2026-07-01', '2026-07-01', 'SEKOLAH', 'MANUAL', 1, '2026-06-27 15:23:01', '2026-06-27 15:23:01');

-- --------------------------------------------------------

--
-- Table structure for table `jabatans`
--

CREATE TABLE `jabatans` (
  `id` varchar(36) NOT NULL,
  `jabatan` varchar(255) NOT NULL,
  `nominal_gaji` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jabatans`
--

INSERT INTO `jabatans` (`id`, `jabatan`, `nominal_gaji`, `created_at`, `updated_at`) VALUES
('2b344078-2a25-4ee8-b539-763391512335', 'admin', 70000, '2025-09-14 03:27:08', '2026-07-15 10:47:40'),
('6f2a0f4a-e08c-4129-8c2c-c23b4d1ee06e', 'Kepala Sekolah', 15000, '2025-08-30 01:19:46', '2025-10-22 14:59:09'),
('a1d65e0c-d012-4af8-8250-4aa5551b33de', 'karyawan', 10000, '2025-10-22 14:57:43', '2025-10-22 15:03:51'),
('ab0c3ddc-5594-4080-81b7-63a44b93e3b5', 'sekretaris', 14000, '2025-08-30 03:11:22', '2025-10-22 14:59:49'),
('acbb21cd-2ec6-4a27-ab4f-fa952c4140a5', 'guru', 80000, '2025-09-15 13:22:05', '2026-07-15 10:47:29'),
('de25a748-ce98-4e41-9aad-d6fb83552a00', 'Bendahara', 14000, '2025-08-30 02:56:46', '2025-10-22 14:59:39');

-- --------------------------------------------------------

--
-- Table structure for table `jadwals`
--

CREATE TABLE `jadwals` (
  `id` varchar(36) NOT NULL,
  `guru_id` varchar(36) NOT NULL,
  `ruangan_id` varchar(36) NOT NULL,
  `mapel_id` varchar(36) NOT NULL,
  `kelas_id` varchar(36) NOT NULL,
  `hari` enum('Senin','Selasa','Rabu','Kamis','Jumat','Sabtu','Minggu') NOT NULL,
  `jam_mulai` time NOT NULL,
  `jam_selesai` time NOT NULL,
  `total_jam` varchar(10) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jadwals`
--

INSERT INTO `jadwals` (`id`, `guru_id`, `ruangan_id`, `mapel_id`, `kelas_id`, `hari`, `jam_mulai`, `jam_selesai`, `total_jam`, `created_at`, `updated_at`) VALUES
('5473c067-3fe2-4a63-b874-4e5ae8a02a0e', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '01c35dde-8f21-442f-90f7-fe4a341daae3', '222b8c19-9689-4dc2-b886-792308c8f950', '1c70bca5-5de3-44c7-b324-23bf7827246a', 'Sabtu', '20:00:00', '22:00:00', '2', '2025-09-14 02:46:59', '2026-06-27 13:29:15'),
('8c5be31b-ed25-4c84-af47-73b01fc2194f', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '01c35dde-8f21-442f-90f7-fe4a341daae3', '34efa3d6-69f3-4807-a240-528609733f4b', '1c70bca5-5de3-44c7-b324-23bf7827246a', 'Kamis', '22:25:00', '23:15:00', '1', '2026-07-09 05:25:29', '2026-08-13 16:11:23'),
('9eee109e-68c1-432b-8672-01a6167509dd', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '01c35dde-8f21-442f-90f7-fe4a341daae3', '222b8c19-9689-4dc2-b886-792308c8f950', '1c70bca5-5de3-44c7-b324-23bf7827246a', 'Jumat', '09:00:00', '10:00:00', '1', '2026-07-12 14:25:39', '2026-08-14 02:24:58'),
('ae3d1d5a-a7df-4156-91e6-017110d2254a', 'a0173faf-74ee-4083-8198-e97dcfe7fe61', '01c35dde-8f21-442f-90f7-fe4a341daae3', '34efa3d6-69f3-4807-a240-528609733f4b', '53c03f6e-4f7e-42ec-b953-79ab2fc00434', 'Senin', '13:33:00', '14:33:00', '1', '2026-06-30 05:33:48', '2026-06-30 05:33:48'),
('d05218be-a1e9-43b6-9e14-24657e500d58', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '01c35dde-8f21-442f-90f7-fe4a341daae3', '72d2e65b-067a-48c0-8e46-5854e0569462', '00e46c4f-c1b4-4d2a-bede-05a4fc5d34e3', 'Minggu', '21:00:00', '22:00:00', '1', '2025-09-14 03:44:38', '2026-07-12 14:02:28'),
('e71b0eb3-41eb-4bca-a552-1baba88217fd', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', '01c35dde-8f21-442f-90f7-fe4a341daae3', '222b8c19-9689-4dc2-b886-792308c8f950', '53c03f6e-4f7e-42ec-b953-79ab2fc00434', 'Minggu', '14:22:00', '15:22:00', '2', '2026-06-29 10:22:51', '2026-07-15 10:46:51');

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
-- Table structure for table `jurusans`
--

CREATE TABLE `jurusans` (
  `id` varchar(36) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jurusans`
--

INSERT INTO `jurusans` (`id`, `nama`, `created_at`, `updated_at`) VALUES
('0f301b86-e044-442a-8cee-4461b1618425', 'ips', '2025-09-15 06:14:54', '2025-09-15 06:14:54'),
('4868a62c-eca1-4f7b-a99a-8f1065f7887e', 'tkj', '2025-09-04 09:29:57', '2025-09-04 09:29:57'),
('9f6aa7e2-18e4-4642-9e28-a41b04bf93a4', 'sija', '2025-09-04 13:10:33', '2025-09-04 13:33:35'),
('e3cbca19-3f85-4d95-b125-f653d7679896', 'ipa', '2025-09-15 06:14:54', '2025-09-15 06:14:54');

-- --------------------------------------------------------

--
-- Table structure for table `kelass`
--

CREATE TABLE `kelass` (
  `id` varchar(36) NOT NULL,
  `jurusan_id` varchar(36) NOT NULL,
  `kelas` varchar(255) NOT NULL,
  `rombel` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kelass`
--

INSERT INTO `kelass` (`id`, `jurusan_id`, `kelas`, `rombel`, `created_at`, `updated_at`) VALUES
('00e46c4f-c1b4-4d2a-bede-05a4fc5d34e3', '9f6aa7e2-18e4-4642-9e28-a41b04bf93a4', 'X', 'b', '2025-09-09 12:05:56', '2025-09-09 12:05:56'),
('1c70bca5-5de3-44c7-b324-23bf7827246a', '4868a62c-eca1-4f7b-a99a-8f1065f7887e', '1', 's', '2025-08-30 01:18:40', '2025-08-30 01:18:40'),
('2c10d3dd-ad2e-4446-b8a3-e116cdbb9563', '9f6aa7e2-18e4-4642-9e28-a41b04bf93a4', 'x', 'e', '2025-09-15 06:26:57', '2025-09-15 06:26:57'),
('53c03f6e-4f7e-42ec-b953-79ab2fc00434', '4868a62c-eca1-4f7b-a99a-8f1065f7887e', '2', 'a', '2025-08-30 01:19:31', '2025-08-30 01:19:31'),
('575b4336-404c-43f6-8b05-4b1c292d4936', '9f6aa7e2-18e4-4642-9e28-a41b04bf93a4', 'X', 'c', '2025-09-09 12:05:56', '2025-09-09 12:05:56'),
('6ef91338-9b59-454b-9c23-ceb63c368089', '4868a62c-eca1-4f7b-a99a-8f1065f7887e', '3', 'a', '2025-08-30 04:17:38', '2025-08-30 04:17:38'),
('77c11486-a0b5-4188-b829-4050677a14c1', '9f6aa7e2-18e4-4642-9e28-a41b04bf93a4', 'x', 'a', '2025-09-03 13:23:12', '2025-09-04 13:10:46'),
('9811c6e9-3b1f-412d-94dd-427e91b5b8a0', '9f6aa7e2-18e4-4642-9e28-a41b04bf93a4', 'X', 'd', '2025-09-09 12:05:56', '2025-09-09 12:05:56'),
('fd16ad7e-28cc-4490-9742-f3d3d201b273', '9f6aa7e2-18e4-4642-9e28-a41b04bf93a4', 'x', 'f', '2025-09-15 06:26:57', '2025-09-15 06:26:57');

-- --------------------------------------------------------

--
-- Table structure for table `mata_pelajarans`
--

CREATE TABLE `mata_pelajarans` (
  `id` varchar(36) NOT NULL,
  `nama_mapel` varchar(100) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `mata_pelajarans`
--

INSERT INTO `mata_pelajarans` (`id`, `nama_mapel`, `created_at`, `updated_at`) VALUES
('222b8c19-9689-4dc2-b886-792308c8f950', 'jaringan', '2025-08-30 06:08:18', '2025-08-30 06:08:18'),
('34efa3d6-69f3-4807-a240-528609733f4b', 'bahasa indos', '2025-09-15 10:58:41', '2025-10-03 08:07:08'),
('72d2e65b-067a-48c0-8e46-5854e0569462', 'desain visual', '2025-08-30 06:29:09', '2025-08-30 06:29:09'),
('893a4199-7299-4504-a131-edebf50baea4', 'ilustrasi', '2025-09-02 18:02:24', '2025-09-02 18:02:24'),
('c1891009-1065-41cc-b8e9-f46a86f18066', 'bahasa jawa', '2025-09-02 18:34:18', '2025-09-02 18:34:18'),
('f34db4d8-b226-4213-be63-762dd8794e43', 'indo', '2025-08-30 03:34:40', '2025-08-30 03:37:14');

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
(74, '0001_01_01_000000_create_users_table', 1),
(75, '0001_01_01_000001_create_cache_table', 1),
(76, '0001_01_01_000002_create_jobs_table', 1),
(77, '2025_08_10_094116_create_gurus_table', 1),
(78, '2025_08_10_094125_create_mata_pelajarans_table', 1),
(79, '2025_08_10_094132_create_jadwals_table', 1),
(80, '2025_08_10_094140_create_absensis_table', 1),
(81, '2025_08_10_094148_create_penggajians_table', 1),
(82, '2025_08_18_054456_create_jabatans_table', 1),
(83, '2025_08_18_093158_create_kelass_table', 1),
(84, '2025_09_02_110104_create_qr_kelas_table', 2),
(85, '2025_09_04_133642_create_jurusans_table', 3),
(86, '2025_09_04_133653_create_ruangans_table', 3),
(88, '2025_09_09_121331_create_settings_table', 4),
(92, '2025_10_03_225832_create_qr_guru_table', 5),
(93, '2025_10_03_234250_create_absensi_harians_table', 5),
(94, '2025_11_02_025657_create_potongans_table', 6),
(96, '2026_06_27_212523_create_hari_liburs_table', 7),
(97, '2026_07_16_151444_create_pulse_tables', 8);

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
-- Table structure for table `potongans`
--

CREATE TABLE `potongans` (
  `id` varchar(36) NOT NULL,
  `nama_potongan` varchar(100) NOT NULL,
  `jumlah_potongan` int(11) NOT NULL,
  `keterangan` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `potongans`
--

INSERT INTO `potongans` (`id`, `nama_potongan`, `jumlah_potongan`, `keterangan`, `created_at`, `updated_at`) VALUES
('93424fa9-0f9a-4cf5-ac9f-86b25e3b43d1', 'bpjs', 15000, NULL, '2025-11-01 20:24:41', '2025-11-01 20:24:41'),
('b905ad12-c23d-41c5-8006-d806a3ec75e8', 'asuransi', 50000, 'asuransi jiwa', '2025-11-01 20:25:15', '2025-11-01 20:25:15');

-- --------------------------------------------------------

--
-- Table structure for table `pulse_aggregates`
--

CREATE TABLE `pulse_aggregates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `bucket` int(10) UNSIGNED NOT NULL,
  `period` mediumint(8) UNSIGNED NOT NULL,
  `type` varchar(255) NOT NULL,
  `key` mediumtext NOT NULL,
  `key_hash` binary(16) GENERATED ALWAYS AS (unhex(md5(`key`))) VIRTUAL,
  `aggregate` varchar(255) NOT NULL,
  `value` decimal(20,2) NOT NULL,
  `count` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pulse_aggregates`
--

INSERT INTO `pulse_aggregates` (`id`, `bucket`, `period`, `type`, `key`, `aggregate`, `value`, `count`) VALUES
(752, 1786636380, 60, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'count', 1.00, NULL),
(753, 1786636080, 360, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'count', 1.00, NULL),
(754, 1786635360, 1440, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'count', 5.00, NULL),
(755, 1786629600, 10080, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'count', 7.00, NULL),
(756, 1786636380, 60, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'max', 8845.00, NULL),
(757, 1786636080, 360, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'max', 8845.00, NULL),
(758, 1786635360, 1440, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'max', 8845.00, NULL),
(759, 1786629600, 10080, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'max', 8845.00, NULL),
(760, 1786636380, 60, 'slow_request', '[\"GET\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@login\"]', 'count', 1.00, NULL),
(761, 1786636080, 360, 'slow_request', '[\"GET\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@login\"]', 'count', 1.00, NULL),
(762, 1786635360, 1440, 'slow_request', '[\"GET\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@login\"]', 'count', 2.00, NULL),
(763, 1786629600, 10080, 'slow_request', '[\"GET\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@login\"]', 'count', 2.00, NULL),
(764, 1786636380, 60, 'slow_request', '[\"GET\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@login\"]', 'max', 1495.00, NULL),
(765, 1786636080, 360, 'slow_request', '[\"GET\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@login\"]', 'max', 1495.00, NULL),
(766, 1786635360, 1440, 'slow_request', '[\"GET\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@login\"]', 'max', 1495.00, NULL),
(767, 1786629600, 10080, 'slow_request', '[\"GET\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@login\"]', 'max', 1495.00, NULL),
(768, 1786636380, 60, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'count', 1.00, NULL),
(769, 1786636080, 360, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'count', 1.00, NULL),
(770, 1786635360, 1440, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'count', 4.00, NULL),
(771, 1786629600, 10080, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'count', 4.00, NULL),
(772, 1786636380, 60, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 1.00, NULL),
(773, 1786636080, 360, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 1.00, NULL),
(774, 1786635360, 1440, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 10.00, NULL),
(775, 1786629600, 10080, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 21.00, NULL),
(776, 1786636380, 60, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 1.00, NULL),
(777, 1786636080, 360, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 1.00, NULL),
(778, 1786635360, 1440, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 18.00, NULL),
(779, 1786629600, 10080, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 47.00, NULL),
(780, 1786636380, 60, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'max', 3531.00, NULL),
(781, 1786636080, 360, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'max', 3531.00, NULL),
(782, 1786635360, 1440, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'max', 3531.00, NULL),
(783, 1786629600, 10080, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'max', 3531.00, NULL),
(784, 1786636440, 60, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'count', 1.00, NULL),
(785, 1786636440, 360, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'count', 4.00, NULL),
(786, 1786636440, 60, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 3.00, NULL),
(787, 1786636440, 360, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 9.00, NULL),
(788, 1786636440, 60, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 4.00, NULL),
(789, 1786636440, 360, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 17.00, NULL),
(796, 1786636440, 60, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'max', 1309.00, NULL),
(797, 1786636440, 360, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'max', 1729.00, NULL),
(800, 1786636440, 60, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/validasi\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@validateScanGuru\"]', 'count', 1.00, NULL),
(801, 1786636440, 360, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/validasi\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@validateScanGuru\"]', 'count', 1.00, NULL),
(802, 1786635360, 1440, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/validasi\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@validateScanGuru\"]', 'count', 1.00, NULL),
(803, 1786629600, 10080, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/validasi\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@validateScanGuru\"]', 'count', 1.00, NULL),
(812, 1786636440, 60, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/validasi\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@validateScanGuru\"]', 'max', 4552.00, NULL),
(813, 1786636440, 360, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/validasi\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@validateScanGuru\"]', 'max', 4552.00, NULL),
(814, 1786635360, 1440, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/validasi\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@validateScanGuru\"]', 'max', 4552.00, NULL),
(815, 1786629600, 10080, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/validasi\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@validateScanGuru\"]', 'max', 4552.00, NULL),
(816, 1786636440, 60, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'count', 1.00, NULL),
(817, 1786636440, 360, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'count', 1.00, NULL),
(818, 1786635360, 1440, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'count', 1.00, NULL),
(819, 1786629600, 10080, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'count', 6.00, NULL),
(828, 1786636440, 60, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'max', 3752.00, NULL),
(829, 1786636440, 360, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'max', 3752.00, NULL),
(830, 1786635360, 1440, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'max', 3752.00, NULL),
(831, 1786629600, 10080, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'max', 3752.00, NULL),
(836, 1786636500, 60, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 5.00, NULL),
(840, 1786636500, 60, 'slow_request', '[\"GET\",\"\\/absensi-harian\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@index\"]', 'count', 1.00, NULL),
(841, 1786636440, 360, 'slow_request', '[\"GET\",\"\\/absensi-harian\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@index\"]', 'count', 1.00, NULL),
(842, 1786635360, 1440, 'slow_request', '[\"GET\",\"\\/absensi-harian\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@index\"]', 'count', 1.00, NULL),
(843, 1786629600, 10080, 'slow_request', '[\"GET\",\"\\/absensi-harian\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@index\"]', 'count', 2.00, NULL),
(844, 1786636500, 60, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 2.00, NULL),
(852, 1786636500, 60, 'slow_request', '[\"GET\",\"\\/absensi-harian\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@index\"]', 'max', 2954.00, NULL),
(853, 1786636440, 360, 'slow_request', '[\"GET\",\"\\/absensi-harian\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@index\"]', 'max', 2954.00, NULL),
(854, 1786635360, 1440, 'slow_request', '[\"GET\",\"\\/absensi-harian\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@index\"]', 'max', 2954.00, NULL),
(855, 1786629600, 10080, 'slow_request', '[\"GET\",\"\\/absensi-harian\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@index\"]', 'max', 2954.00, NULL),
(864, 1786636500, 60, 'slow_request', '[\"GET\",\"\\/logout\",\"App\\\\Http\\\\Controllers\\\\AdminController@logout\"]', 'count', 1.00, NULL),
(865, 1786636440, 360, 'slow_request', '[\"GET\",\"\\/logout\",\"App\\\\Http\\\\Controllers\\\\AdminController@logout\"]', 'count', 1.00, NULL),
(866, 1786635360, 1440, 'slow_request', '[\"GET\",\"\\/logout\",\"App\\\\Http\\\\Controllers\\\\AdminController@logout\"]', 'count', 1.00, NULL),
(867, 1786629600, 10080, 'slow_request', '[\"GET\",\"\\/logout\",\"App\\\\Http\\\\Controllers\\\\AdminController@logout\"]', 'count', 1.00, NULL),
(876, 1786636500, 60, 'slow_request', '[\"GET\",\"\\/logout\",\"App\\\\Http\\\\Controllers\\\\AdminController@logout\"]', 'max', 1724.00, NULL),
(877, 1786636440, 360, 'slow_request', '[\"GET\",\"\\/logout\",\"App\\\\Http\\\\Controllers\\\\AdminController@logout\"]', 'max', 1724.00, NULL),
(878, 1786635360, 1440, 'slow_request', '[\"GET\",\"\\/logout\",\"App\\\\Http\\\\Controllers\\\\AdminController@logout\"]', 'max', 1724.00, NULL),
(879, 1786629600, 10080, 'slow_request', '[\"GET\",\"\\/logout\",\"App\\\\Http\\\\Controllers\\\\AdminController@logout\"]', 'max', 1724.00, NULL),
(880, 1786636500, 60, 'slow_request', '[\"GET\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@login\"]', 'count', 1.00, NULL),
(881, 1786636440, 360, 'slow_request', '[\"GET\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@login\"]', 'count', 1.00, NULL),
(884, 1786636500, 60, 'slow_request', '[\"GET\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@login\"]', 'max', 1190.00, NULL),
(885, 1786636440, 360, 'slow_request', '[\"GET\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@login\"]', 'max', 1190.00, NULL),
(888, 1786636500, 60, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'count', 1.00, NULL),
(889, 1786636440, 360, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'count', 3.00, NULL),
(890, 1786636500, 60, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 2.00, NULL),
(891, 1786636440, 360, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 8.00, NULL),
(892, 1786635360, 1440, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 8.00, NULL),
(893, 1786629600, 10080, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 25.00, NULL),
(894, 1786636500, 60, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 3.00, NULL),
(895, 1786636440, 360, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 15.00, NULL),
(896, 1786635360, 1440, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 15.00, NULL),
(897, 1786629600, 10080, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 77.00, NULL),
(900, 1786636500, 60, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'max', 2215.00, NULL),
(901, 1786636440, 360, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'max', 2887.00, NULL),
(904, 1786636500, 60, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'count', 1.00, NULL),
(916, 1786636500, 60, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'max', 1729.00, NULL),
(924, 1786636560, 60, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 2.00, NULL),
(932, 1786636620, 60, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 6.00, NULL),
(936, 1786636620, 60, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/datang\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@absenDatang\"]', 'count', 1.00, NULL),
(937, 1786636440, 360, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/datang\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@absenDatang\"]', 'count', 1.00, NULL),
(938, 1786635360, 1440, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/datang\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@absenDatang\"]', 'count', 1.00, NULL),
(939, 1786629600, 10080, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/datang\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@absenDatang\"]', 'count', 1.00, NULL),
(940, 1786636620, 60, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 4.00, NULL),
(948, 1786636620, 60, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/datang\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@absenDatang\"]', 'max', 9423.00, NULL),
(949, 1786636440, 360, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/datang\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@absenDatang\"]', 'max', 9423.00, NULL),
(950, 1786635360, 1440, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/datang\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@absenDatang\"]', 'max', 9423.00, NULL),
(951, 1786629600, 10080, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/datang\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@absenDatang\"]', 'max', 9423.00, NULL),
(952, 1786636620, 60, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'count', 1.00, NULL),
(964, 1786636620, 60, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'max', 1458.00, NULL),
(968, 1786636620, 60, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'count', 1.00, NULL),
(969, 1786636440, 360, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'count', 2.00, NULL),
(970, 1786635360, 1440, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'count', 2.00, NULL),
(971, 1786629600, 10080, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'count', 4.00, NULL),
(980, 1786636620, 60, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'max', 1896.00, NULL),
(981, 1786636440, 360, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'max', 1896.00, NULL),
(982, 1786635360, 1440, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'max', 1896.00, NULL),
(983, 1786629600, 10080, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'max', 1896.00, NULL),
(984, 1786636620, 60, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 'count', 1.00, NULL),
(985, 1786636440, 360, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 'count', 2.00, NULL),
(986, 1786635360, 1440, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 'count', 2.00, NULL),
(987, 1786629600, 10080, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 'count', 3.00, NULL),
(996, 1786636620, 60, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 'max', 6119.00, NULL),
(997, 1786636440, 360, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 'max', 6119.00, NULL),
(998, 1786635360, 1440, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 'max', 6119.00, NULL),
(999, 1786629600, 10080, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 'max', 6119.00, NULL),
(1004, 1786636680, 60, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'count', 2.00, NULL),
(1008, 1786636680, 60, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'max', 2887.00, NULL),
(1020, 1786636680, 60, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 5.00, NULL),
(1024, 1786636680, 60, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'count', 1.00, NULL),
(1025, 1786636680, 60, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 3.00, NULL),
(1036, 1786636680, 60, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'max', 1406.00, NULL),
(1040, 1786636680, 60, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 'count', 1.00, NULL),
(1052, 1786636680, 60, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 'max', 1186.00, NULL),
(1060, 1786636680, 60, 'slow_request', '[\"GET\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@show\"]', 'count', 1.00, NULL),
(1061, 1786636440, 360, 'slow_request', '[\"GET\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@show\"]', 'count', 1.00, NULL),
(1062, 1786635360, 1440, 'slow_request', '[\"GET\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@show\"]', 'count', 1.00, NULL),
(1063, 1786629600, 10080, 'slow_request', '[\"GET\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@show\"]', 'count', 2.00, NULL),
(1072, 1786636680, 60, 'slow_request', '[\"GET\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@show\"]', 'max', 1166.00, NULL),
(1073, 1786636440, 360, 'slow_request', '[\"GET\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@show\"]', 'max', 1166.00, NULL),
(1074, 1786635360, 1440, 'slow_request', '[\"GET\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@show\"]', 'max', 1166.00, NULL),
(1075, 1786629600, 10080, 'slow_request', '[\"GET\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@show\"]', 'max', 1205.00, NULL),
(1076, 1786636740, 60, 'slow_request', '[\"PUT\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@update\"]', 'count', 1.00, NULL),
(1077, 1786636440, 360, 'slow_request', '[\"PUT\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@update\"]', 'count', 1.00, NULL),
(1078, 1786635360, 1440, 'slow_request', '[\"PUT\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@update\"]', 'count', 1.00, NULL),
(1079, 1786629600, 10080, 'slow_request', '[\"PUT\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@update\"]', 'count', 3.00, NULL),
(1080, 1786636740, 60, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 1.00, NULL),
(1081, 1786636740, 60, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 3.00, NULL),
(1088, 1786636740, 60, 'slow_request', '[\"PUT\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@update\"]', 'max', 2405.00, NULL),
(1089, 1786636440, 360, 'slow_request', '[\"PUT\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@update\"]', 'max', 2405.00, NULL),
(1090, 1786635360, 1440, 'slow_request', '[\"PUT\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@update\"]', 'max', 2405.00, NULL),
(1091, 1786629600, 10080, 'slow_request', '[\"PUT\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@update\"]', 'max', 2405.00, NULL),
(1100, 1786636740, 60, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 4.00, NULL),
(1104, 1786636740, 60, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'count', 1.00, NULL),
(1105, 1786636740, 60, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 2.00, NULL),
(1116, 1786636740, 60, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'max', 1143.00, NULL),
(1124, 1786636740, 60, 'slow_request', '[\"POST\",\"\\/absensi\\/scan\",\"App\\\\Http\\\\Controllers\\\\absenqrController@scanKelas\"]', 'count', 1.00, NULL),
(1125, 1786636440, 360, 'slow_request', '[\"POST\",\"\\/absensi\\/scan\",\"App\\\\Http\\\\Controllers\\\\absenqrController@scanKelas\"]', 'count', 1.00, NULL),
(1126, 1786635360, 1440, 'slow_request', '[\"POST\",\"\\/absensi\\/scan\",\"App\\\\Http\\\\Controllers\\\\absenqrController@scanKelas\"]', 'count', 1.00, NULL),
(1127, 1786629600, 10080, 'slow_request', '[\"POST\",\"\\/absensi\\/scan\",\"App\\\\Http\\\\Controllers\\\\absenqrController@scanKelas\"]', 'count', 1.00, NULL),
(1136, 1786636740, 60, 'slow_request', '[\"POST\",\"\\/absensi\\/scan\",\"App\\\\Http\\\\Controllers\\\\absenqrController@scanKelas\"]', 'max', 13953.00, NULL),
(1137, 1786636440, 360, 'slow_request', '[\"POST\",\"\\/absensi\\/scan\",\"App\\\\Http\\\\Controllers\\\\absenqrController@scanKelas\"]', 'max', 13953.00, NULL),
(1138, 1786635360, 1440, 'slow_request', '[\"POST\",\"\\/absensi\\/scan\",\"App\\\\Http\\\\Controllers\\\\absenqrController@scanKelas\"]', 'max', 13953.00, NULL),
(1139, 1786629600, 10080, 'slow_request', '[\"POST\",\"\\/absensi\\/scan\",\"App\\\\Http\\\\Controllers\\\\absenqrController@scanKelas\"]', 'max', 13953.00, NULL),
(1140, 1786636800, 60, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 13.00, NULL),
(1141, 1786636800, 360, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 34.00, NULL),
(1142, 1786636800, 1440, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 47.00, NULL),
(1148, 1786636800, 60, 'exception', '[\"Symfony\\\\Component\\\\Console\\\\Exception\\\\CommandNotFoundException\",\"vendor\\\\symfony\\\\console\\\\Application.php:766\"]', 'count', 2.00, NULL),
(1149, 1786636800, 360, 'exception', '[\"Symfony\\\\Component\\\\Console\\\\Exception\\\\CommandNotFoundException\",\"vendor\\\\symfony\\\\console\\\\Application.php:766\"]', 'count', 2.00, NULL),
(1150, 1786636800, 1440, 'exception', '[\"Symfony\\\\Component\\\\Console\\\\Exception\\\\CommandNotFoundException\",\"vendor\\\\symfony\\\\console\\\\Application.php:766\"]', 'count', 2.00, NULL),
(1151, 1786629600, 10080, 'exception', '[\"Symfony\\\\Component\\\\Console\\\\Exception\\\\CommandNotFoundException\",\"vendor\\\\symfony\\\\console\\\\Application.php:766\"]', 'count', 2.00, NULL),
(1152, 1786636800, 60, 'exception', '[\"Symfony\\\\Component\\\\Console\\\\Exception\\\\CommandNotFoundException\",\"vendor\\\\symfony\\\\console\\\\Application.php:766\"]', 'max', 1786636802.00, NULL),
(1153, 1786636800, 360, 'exception', '[\"Symfony\\\\Component\\\\Console\\\\Exception\\\\CommandNotFoundException\",\"vendor\\\\symfony\\\\console\\\\Application.php:766\"]', 'max', 1786636802.00, NULL),
(1154, 1786636800, 1440, 'exception', '[\"Symfony\\\\Component\\\\Console\\\\Exception\\\\CommandNotFoundException\",\"vendor\\\\symfony\\\\console\\\\Application.php:766\"]', 'max', 1786636802.00, NULL),
(1155, 1786629600, 10080, 'exception', '[\"Symfony\\\\Component\\\\Console\\\\Exception\\\\CommandNotFoundException\",\"vendor\\\\symfony\\\\console\\\\Application.php:766\"]', 'max', 1786636802.00, NULL),
(1156, 1786636800, 60, 'exception', '[\"Exception\",\"vendor\\\\laravel\\\\framework\\\\src\\\\Illuminate\\\\Console\\\\Scheduling\\\\ScheduleRunCommand.php:207\"]', 'count', 2.00, NULL),
(1157, 1786636800, 360, 'exception', '[\"Exception\",\"vendor\\\\laravel\\\\framework\\\\src\\\\Illuminate\\\\Console\\\\Scheduling\\\\ScheduleRunCommand.php:207\"]', 'count', 2.00, NULL),
(1158, 1786636800, 1440, 'exception', '[\"Exception\",\"vendor\\\\laravel\\\\framework\\\\src\\\\Illuminate\\\\Console\\\\Scheduling\\\\ScheduleRunCommand.php:207\"]', 'count', 2.00, NULL),
(1159, 1786629600, 10080, 'exception', '[\"Exception\",\"vendor\\\\laravel\\\\framework\\\\src\\\\Illuminate\\\\Console\\\\Scheduling\\\\ScheduleRunCommand.php:207\"]', 'count', 2.00, NULL),
(1160, 1786636800, 60, 'exception', '[\"Exception\",\"vendor\\\\laravel\\\\framework\\\\src\\\\Illuminate\\\\Console\\\\Scheduling\\\\ScheduleRunCommand.php:207\"]', 'max', 1786636804.00, NULL),
(1161, 1786636800, 360, 'exception', '[\"Exception\",\"vendor\\\\laravel\\\\framework\\\\src\\\\Illuminate\\\\Console\\\\Scheduling\\\\ScheduleRunCommand.php:207\"]', 'max', 1786636804.00, NULL),
(1162, 1786636800, 1440, 'exception', '[\"Exception\",\"vendor\\\\laravel\\\\framework\\\\src\\\\Illuminate\\\\Console\\\\Scheduling\\\\ScheduleRunCommand.php:207\"]', 'max', 1786636804.00, NULL),
(1163, 1786629600, 10080, 'exception', '[\"Exception\",\"vendor\\\\laravel\\\\framework\\\\src\\\\Illuminate\\\\Console\\\\Scheduling\\\\ScheduleRunCommand.php:207\"]', 'max', 1786636804.00, NULL),
(1164, 1786636800, 60, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'count', 1.00, NULL),
(1165, 1786636800, 360, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'count', 2.00, NULL),
(1166, 1786636800, 1440, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'count', 5.00, NULL),
(1167, 1786636800, 60, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 4.00, NULL),
(1168, 1786636800, 360, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 12.00, NULL),
(1169, 1786636800, 1440, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 16.00, NULL),
(1176, 1786636800, 60, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'max', 1413.00, NULL),
(1177, 1786636800, 360, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'max', 1434.00, NULL),
(1178, 1786636800, 1440, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'max', 1596.00, NULL),
(1184, 1786636800, 60, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'count', 1.00, NULL),
(1185, 1786636800, 360, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'count', 1.00, NULL),
(1186, 1786636800, 1440, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'count', 1.00, NULL),
(1196, 1786636800, 60, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'max', 1098.00, NULL),
(1197, 1786636800, 360, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'max', 1098.00, NULL),
(1198, 1786636800, 1440, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'max', 1098.00, NULL),
(1204, 1786636800, 60, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'count', 2.00, NULL),
(1205, 1786636800, 360, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'count', 2.00, NULL),
(1206, 1786636800, 1440, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'count', 2.00, NULL),
(1216, 1786636800, 60, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'max', 1499.00, NULL),
(1217, 1786636800, 360, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'max', 1499.00, NULL),
(1218, 1786636800, 1440, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'max', 1499.00, NULL),
(1256, 1786636860, 60, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'count', 1.00, NULL),
(1257, 1786636860, 60, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 3.00, NULL),
(1258, 1786636860, 60, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 13.00, NULL),
(1268, 1786636860, 60, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'max', 1434.00, NULL),
(1292, 1786636860, 60, 'slow_request', '[\"GET\",\"\\/rekap-absensi\\/guru\",\"App\\\\Http\\\\Controllers\\\\GajiController@dindex\"]', 'count', 1.00, NULL),
(1293, 1786636800, 360, 'slow_request', '[\"GET\",\"\\/rekap-absensi\\/guru\",\"App\\\\Http\\\\Controllers\\\\GajiController@dindex\"]', 'count', 1.00, NULL),
(1294, 1786636800, 1440, 'slow_request', '[\"GET\",\"\\/rekap-absensi\\/guru\",\"App\\\\Http\\\\Controllers\\\\GajiController@dindex\"]', 'count', 1.00, NULL),
(1295, 1786629600, 10080, 'slow_request', '[\"GET\",\"\\/rekap-absensi\\/guru\",\"App\\\\Http\\\\Controllers\\\\GajiController@dindex\"]', 'count', 1.00, NULL),
(1304, 1786636860, 60, 'slow_request', '[\"GET\",\"\\/rekap-absensi\\/guru\",\"App\\\\Http\\\\Controllers\\\\GajiController@dindex\"]', 'max', 2133.00, NULL),
(1305, 1786636800, 360, 'slow_request', '[\"GET\",\"\\/rekap-absensi\\/guru\",\"App\\\\Http\\\\Controllers\\\\GajiController@dindex\"]', 'max', 2133.00, NULL),
(1306, 1786636800, 1440, 'slow_request', '[\"GET\",\"\\/rekap-absensi\\/guru\",\"App\\\\Http\\\\Controllers\\\\GajiController@dindex\"]', 'max', 2133.00, NULL),
(1307, 1786629600, 10080, 'slow_request', '[\"GET\",\"\\/rekap-absensi\\/guru\",\"App\\\\Http\\\\Controllers\\\\GajiController@dindex\"]', 'max', 2133.00, NULL),
(1320, 1786636860, 60, 'slow_request', '[\"POST\",\"\\/rekap\\/total\",\"App\\\\Http\\\\Controllers\\\\GajiController@rekapTotal\"]', 'count', 1.00, NULL),
(1321, 1786636800, 360, 'slow_request', '[\"POST\",\"\\/rekap\\/total\",\"App\\\\Http\\\\Controllers\\\\GajiController@rekapTotal\"]', 'count', 2.00, NULL),
(1322, 1786636800, 1440, 'slow_request', '[\"POST\",\"\\/rekap\\/total\",\"App\\\\Http\\\\Controllers\\\\GajiController@rekapTotal\"]', 'count', 2.00, NULL),
(1323, 1786629600, 10080, 'slow_request', '[\"POST\",\"\\/rekap\\/total\",\"App\\\\Http\\\\Controllers\\\\GajiController@rekapTotal\"]', 'count', 2.00, NULL),
(1332, 1786636860, 60, 'slow_request', '[\"POST\",\"\\/rekap\\/total\",\"App\\\\Http\\\\Controllers\\\\GajiController@rekapTotal\"]', 'max', 1093.00, NULL),
(1333, 1786636800, 360, 'slow_request', '[\"POST\",\"\\/rekap\\/total\",\"App\\\\Http\\\\Controllers\\\\GajiController@rekapTotal\"]', 'max', 1181.00, NULL),
(1334, 1786636800, 1440, 'slow_request', '[\"POST\",\"\\/rekap\\/total\",\"App\\\\Http\\\\Controllers\\\\GajiController@rekapTotal\"]', 'max', 1181.00, NULL),
(1335, 1786629600, 10080, 'slow_request', '[\"POST\",\"\\/rekap\\/total\",\"App\\\\Http\\\\Controllers\\\\GajiController@rekapTotal\"]', 'max', 1181.00, NULL),
(1344, 1786636920, 60, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 6.00, NULL),
(1348, 1786636920, 60, 'slow_request', '[\"POST\",\"\\/rekap\\/total\",\"App\\\\Http\\\\Controllers\\\\GajiController@rekapTotal\"]', 'count', 1.00, NULL),
(1349, 1786636920, 60, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 4.00, NULL),
(1360, 1786636920, 60, 'slow_request', '[\"POST\",\"\\/rekap\\/total\",\"App\\\\Http\\\\Controllers\\\\GajiController@rekapTotal\"]', 'max', 1181.00, NULL),
(1364, 1786636920, 60, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 'count', 1.00, NULL),
(1365, 1786636800, 360, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 'count', 2.00, NULL),
(1366, 1786636800, 1440, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 'count', 2.00, NULL),
(1367, 1786629600, 10080, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 'count', 2.00, NULL),
(1376, 1786636920, 60, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 'max', 2038.00, NULL),
(1377, 1786636800, 360, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 'max', 2038.00, NULL),
(1378, 1786636800, 1440, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 'max', 2038.00, NULL),
(1379, 1786629600, 10080, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 'max', 2038.00, NULL),
(1384, 1786636920, 60, 'slow_request', '[\"POST\",\"\\/gajians\\/filter\",\"App\\\\Http\\\\Controllers\\\\gajiansController@filter\"]', 'count', 1.00, NULL),
(1385, 1786636800, 360, 'slow_request', '[\"POST\",\"\\/gajians\\/filter\",\"App\\\\Http\\\\Controllers\\\\gajiansController@filter\"]', 'count', 1.00, NULL),
(1386, 1786636800, 1440, 'slow_request', '[\"POST\",\"\\/gajians\\/filter\",\"App\\\\Http\\\\Controllers\\\\gajiansController@filter\"]', 'count', 1.00, NULL),
(1387, 1786629600, 10080, 'slow_request', '[\"POST\",\"\\/gajians\\/filter\",\"App\\\\Http\\\\Controllers\\\\gajiansController@filter\"]', 'count', 1.00, NULL),
(1396, 1786636920, 60, 'slow_request', '[\"POST\",\"\\/gajians\\/filter\",\"App\\\\Http\\\\Controllers\\\\gajiansController@filter\"]', 'max', 1434.00, NULL),
(1397, 1786636800, 360, 'slow_request', '[\"POST\",\"\\/gajians\\/filter\",\"App\\\\Http\\\\Controllers\\\\gajiansController@filter\"]', 'max', 1434.00, NULL),
(1398, 1786636800, 1440, 'slow_request', '[\"POST\",\"\\/gajians\\/filter\",\"App\\\\Http\\\\Controllers\\\\gajiansController@filter\"]', 'max', 1434.00, NULL),
(1399, 1786629600, 10080, 'slow_request', '[\"POST\",\"\\/gajians\\/filter\",\"App\\\\Http\\\\Controllers\\\\gajiansController@filter\"]', 'max', 1434.00, NULL),
(1400, 1786636920, 60, 'slow_request', '[\"GET\",\"\\/gaji\\/slip-gaji\\/{guru_id}\\/slip\\/{bulan}\\/{tahun}\",\"App\\\\Http\\\\Controllers\\\\gajiansController@getDataGuru\"]', 'count', 1.00, NULL),
(1401, 1786636800, 360, 'slow_request', '[\"GET\",\"\\/gaji\\/slip-gaji\\/{guru_id}\\/slip\\/{bulan}\\/{tahun}\",\"App\\\\Http\\\\Controllers\\\\gajiansController@getDataGuru\"]', 'count', 2.00, NULL),
(1402, 1786636800, 1440, 'slow_request', '[\"GET\",\"\\/gaji\\/slip-gaji\\/{guru_id}\\/slip\\/{bulan}\\/{tahun}\",\"App\\\\Http\\\\Controllers\\\\gajiansController@getDataGuru\"]', 'count', 2.00, NULL),
(1403, 1786629600, 10080, 'slow_request', '[\"GET\",\"\\/gaji\\/slip-gaji\\/{guru_id}\\/slip\\/{bulan}\\/{tahun}\",\"App\\\\Http\\\\Controllers\\\\gajiansController@getDataGuru\"]', 'count', 2.00, NULL),
(1412, 1786636920, 60, 'slow_request', '[\"GET\",\"\\/gaji\\/slip-gaji\\/{guru_id}\\/slip\\/{bulan}\\/{tahun}\",\"App\\\\Http\\\\Controllers\\\\gajiansController@getDataGuru\"]', 'max', 3725.00, NULL),
(1413, 1786636800, 360, 'slow_request', '[\"GET\",\"\\/gaji\\/slip-gaji\\/{guru_id}\\/slip\\/{bulan}\\/{tahun}\",\"App\\\\Http\\\\Controllers\\\\gajiansController@getDataGuru\"]', 'max', 3725.00, NULL),
(1414, 1786636800, 1440, 'slow_request', '[\"GET\",\"\\/gaji\\/slip-gaji\\/{guru_id}\\/slip\\/{bulan}\\/{tahun}\",\"App\\\\Http\\\\Controllers\\\\gajiansController@getDataGuru\"]', 'max', 3725.00, NULL),
(1415, 1786629600, 10080, 'slow_request', '[\"GET\",\"\\/gaji\\/slip-gaji\\/{guru_id}\\/slip\\/{bulan}\\/{tahun}\",\"App\\\\Http\\\\Controllers\\\\gajiansController@getDataGuru\"]', 'max', 3725.00, NULL),
(1416, 1786636980, 60, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 2.00, NULL),
(1420, 1786636980, 60, 'slow_request', '[\"GET\",\"\\/gaji\\/slip-gaji\\/{guru_id}\\/slip\\/{bulan}\\/{tahun}\",\"App\\\\Http\\\\Controllers\\\\gajiansController@getDataGuru\"]', 'count', 1.00, NULL),
(1421, 1786636980, 60, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 1.00, NULL),
(1432, 1786636980, 60, 'slow_request', '[\"GET\",\"\\/gaji\\/slip-gaji\\/{guru_id}\\/slip\\/{bulan}\\/{tahun}\",\"App\\\\Http\\\\Controllers\\\\gajiansController@getDataGuru\"]', 'max', 1316.00, NULL),
(1436, 1786636980, 60, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 'count', 1.00, NULL),
(1437, 1786636980, 60, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 2.00, NULL),
(1438, 1786636800, 360, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 3.00, NULL),
(1439, 1786636800, 1440, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 11.00, NULL),
(1440, 1786636980, 60, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 7.00, NULL),
(1441, 1786636800, 360, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 11.00, NULL),
(1442, 1786636800, 1440, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 27.00, NULL),
(1448, 1786636980, 60, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 'max', 1167.00, NULL),
(1460, 1786636980, 60, 'slow_request', '[\"GET\",\"\\/guru\",\"App\\\\Http\\\\Controllers\\\\guruController@index\"]', 'count', 1.00, NULL),
(1461, 1786636800, 360, 'slow_request', '[\"GET\",\"\\/guru\",\"App\\\\Http\\\\Controllers\\\\guruController@index\"]', 'count', 2.00, NULL),
(1462, 1786636800, 1440, 'slow_request', '[\"GET\",\"\\/guru\",\"App\\\\Http\\\\Controllers\\\\guruController@index\"]', 'count', 2.00, NULL),
(1463, 1786629600, 10080, 'slow_request', '[\"GET\",\"\\/guru\",\"App\\\\Http\\\\Controllers\\\\guruController@index\"]', 'count', 2.00, NULL),
(1472, 1786636980, 60, 'slow_request', '[\"GET\",\"\\/guru\",\"App\\\\Http\\\\Controllers\\\\guruController@index\"]', 'max', 2215.00, NULL),
(1473, 1786636800, 360, 'slow_request', '[\"GET\",\"\\/guru\",\"App\\\\Http\\\\Controllers\\\\guruController@index\"]', 'max', 2215.00, NULL),
(1474, 1786636800, 1440, 'slow_request', '[\"GET\",\"\\/guru\",\"App\\\\Http\\\\Controllers\\\\guruController@index\"]', 'max', 2215.00, NULL),
(1475, 1786629600, 10080, 'slow_request', '[\"GET\",\"\\/guru\",\"App\\\\Http\\\\Controllers\\\\guruController@index\"]', 'max', 2215.00, NULL),
(1488, 1786637040, 60, 'slow_request', '[\"GET\",\"\\/guru\",\"App\\\\Http\\\\Controllers\\\\guruController@index\"]', 'count', 1.00, NULL),
(1489, 1786637040, 60, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 1.00, NULL),
(1490, 1786637040, 60, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 4.00, NULL),
(1500, 1786637040, 60, 'slow_request', '[\"GET\",\"\\/guru\",\"App\\\\Http\\\\Controllers\\\\guruController@index\"]', 'max', 1474.00, NULL),
(1516, 1786637280, 60, 'slow_request', '[\"GET\",\"\\/absensi-harian\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@index\"]', 'count', 1.00, NULL),
(1517, 1786637160, 360, 'slow_request', '[\"GET\",\"\\/absensi-harian\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@index\"]', 'count', 1.00, NULL),
(1518, 1786636800, 1440, 'slow_request', '[\"GET\",\"\\/absensi-harian\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@index\"]', 'count', 1.00, NULL),
(1519, 1786637280, 60, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 1.00, NULL),
(1520, 1786637160, 360, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 3.00, NULL),
(1521, 1786637280, 60, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 1.00, NULL),
(1522, 1786637160, 360, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 11.00, NULL),
(1528, 1786637280, 60, 'slow_request', '[\"GET\",\"\\/absensi-harian\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@index\"]', 'max', 1813.00, NULL),
(1529, 1786637160, 360, 'slow_request', '[\"GET\",\"\\/absensi-harian\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@index\"]', 'max', 1813.00, NULL),
(1530, 1786636800, 1440, 'slow_request', '[\"GET\",\"\\/absensi-harian\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@index\"]', 'max', 1813.00, NULL),
(1532, 1786637340, 60, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 5.00, NULL),
(1544, 1786637340, 60, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'count', 2.00, NULL),
(1545, 1786637160, 360, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'count', 2.00, NULL),
(1546, 1786637340, 60, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 6.00, NULL),
(1547, 1786637160, 360, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 7.00, NULL),
(1548, 1786637340, 60, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 10.00, NULL),
(1549, 1786637160, 360, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 14.00, NULL),
(1556, 1786637340, 60, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'max', 1560.00, NULL),
(1557, 1786637160, 360, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'max', 1560.00, NULL),
(1564, 1786637340, 60, 'slow_request', '[\"DELETE\",\"\\/absensi-mapel\\/{absensi_mapel}\",\"App\\\\Http\\\\Controllers\\\\absensiController@destroy\"]', 'count', 1.00, NULL),
(1565, 1786637160, 360, 'slow_request', '[\"DELETE\",\"\\/absensi-mapel\\/{absensi_mapel}\",\"App\\\\Http\\\\Controllers\\\\absensiController@destroy\"]', 'count', 1.00, NULL),
(1566, 1786636800, 1440, 'slow_request', '[\"DELETE\",\"\\/absensi-mapel\\/{absensi_mapel}\",\"App\\\\Http\\\\Controllers\\\\absensiController@destroy\"]', 'count', 1.00, NULL),
(1567, 1786629600, 10080, 'slow_request', '[\"DELETE\",\"\\/absensi-mapel\\/{absensi_mapel}\",\"App\\\\Http\\\\Controllers\\\\absensiController@destroy\"]', 'count', 1.00, NULL),
(1576, 1786637340, 60, 'slow_request', '[\"DELETE\",\"\\/absensi-mapel\\/{absensi_mapel}\",\"App\\\\Http\\\\Controllers\\\\absensiController@destroy\"]', 'max', 1197.00, NULL),
(1577, 1786637160, 360, 'slow_request', '[\"DELETE\",\"\\/absensi-mapel\\/{absensi_mapel}\",\"App\\\\Http\\\\Controllers\\\\absensiController@destroy\"]', 'max', 1197.00, NULL),
(1578, 1786636800, 1440, 'slow_request', '[\"DELETE\",\"\\/absensi-mapel\\/{absensi_mapel}\",\"App\\\\Http\\\\Controllers\\\\absensiController@destroy\"]', 'max', 1197.00, NULL),
(1579, 1786629600, 10080, 'slow_request', '[\"DELETE\",\"\\/absensi-mapel\\/{absensi_mapel}\",\"App\\\\Http\\\\Controllers\\\\absensiController@destroy\"]', 'max', 1197.00, NULL),
(1580, 1786637340, 60, 'slow_request', '[\"POST\",\"\\/absensi\\/filter\",\"App\\\\Http\\\\Controllers\\\\absensiController@filter\"]', 'count', 1.00, NULL),
(1581, 1786637160, 360, 'slow_request', '[\"POST\",\"\\/absensi\\/filter\",\"App\\\\Http\\\\Controllers\\\\absensiController@filter\"]', 'count', 1.00, NULL),
(1582, 1786636800, 1440, 'slow_request', '[\"POST\",\"\\/absensi\\/filter\",\"App\\\\Http\\\\Controllers\\\\absensiController@filter\"]', 'count', 1.00, NULL),
(1583, 1786629600, 10080, 'slow_request', '[\"POST\",\"\\/absensi\\/filter\",\"App\\\\Http\\\\Controllers\\\\absensiController@filter\"]', 'count', 1.00, NULL),
(1592, 1786637340, 60, 'slow_request', '[\"POST\",\"\\/absensi\\/filter\",\"App\\\\Http\\\\Controllers\\\\absensiController@filter\"]', 'max', 1212.00, NULL),
(1593, 1786637160, 360, 'slow_request', '[\"POST\",\"\\/absensi\\/filter\",\"App\\\\Http\\\\Controllers\\\\absensiController@filter\"]', 'max', 1212.00, NULL),
(1594, 1786636800, 1440, 'slow_request', '[\"POST\",\"\\/absensi\\/filter\",\"App\\\\Http\\\\Controllers\\\\absensiController@filter\"]', 'max', 1212.00, NULL),
(1595, 1786629600, 10080, 'slow_request', '[\"POST\",\"\\/absensi\\/filter\",\"App\\\\Http\\\\Controllers\\\\absensiController@filter\"]', 'max', 1212.00, NULL),
(1596, 1786637340, 60, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 1.00, NULL),
(1616, 1786637340, 60, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 'count', 1.00, NULL),
(1617, 1786637160, 360, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 'count', 1.00, NULL),
(1618, 1786636800, 1440, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 'count', 1.00, NULL),
(1628, 1786637340, 60, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 'max', 1180.00, NULL),
(1629, 1786637160, 360, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 'max', 1180.00, NULL),
(1630, 1786636800, 1440, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 'max', 1180.00, NULL),
(1636, 1786637340, 60, 'slow_request', '[\"GET\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@show\"]', 'count', 1.00, NULL),
(1637, 1786637160, 360, 'slow_request', '[\"GET\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@show\"]', 'count', 1.00, NULL),
(1638, 1786636800, 1440, 'slow_request', '[\"GET\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@show\"]', 'count', 1.00, NULL),
(1648, 1786637340, 60, 'slow_request', '[\"GET\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@show\"]', 'max', 1205.00, NULL),
(1649, 1786637160, 360, 'slow_request', '[\"GET\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@show\"]', 'max', 1205.00, NULL),
(1650, 1786636800, 1440, 'slow_request', '[\"GET\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@show\"]', 'max', 1205.00, NULL),
(1652, 1786637340, 60, 'slow_request', '[\"PUT\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@update\"]', 'count', 1.00, NULL),
(1653, 1786637160, 360, 'slow_request', '[\"PUT\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@update\"]', 'count', 2.00, NULL),
(1654, 1786636800, 1440, 'slow_request', '[\"PUT\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@update\"]', 'count', 2.00, NULL),
(1664, 1786637340, 60, 'slow_request', '[\"PUT\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@update\"]', 'max', 1213.00, NULL),
(1665, 1786637160, 360, 'slow_request', '[\"PUT\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@update\"]', 'max', 1215.00, NULL),
(1666, 1786636800, 1440, 'slow_request', '[\"PUT\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@update\"]', 'max', 1215.00, NULL),
(1676, 1786637400, 60, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 4.00, NULL),
(1692, 1786637460, 60, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 4.00, NULL),
(1696, 1786637460, 60, 'slow_request', '[\"PUT\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@update\"]', 'count', 1.00, NULL),
(1697, 1786637460, 60, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 1.00, NULL),
(1708, 1786637460, 60, 'slow_request', '[\"PUT\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@update\"]', 'max', 1215.00, NULL),
(1720, 1786637460, 60, 'slow_request', '[\"POST\",\"\\/absensi\\/validate\",\"App\\\\Http\\\\Controllers\\\\absenqrController@validateScan\"]', 'count', 1.00, NULL),
(1721, 1786637160, 360, 'slow_request', '[\"POST\",\"\\/absensi\\/validate\",\"App\\\\Http\\\\Controllers\\\\absenqrController@validateScan\"]', 'count', 1.00, NULL),
(1722, 1786636800, 1440, 'slow_request', '[\"POST\",\"\\/absensi\\/validate\",\"App\\\\Http\\\\Controllers\\\\absenqrController@validateScan\"]', 'count', 2.00, NULL),
(1723, 1786629600, 10080, 'slow_request', '[\"POST\",\"\\/absensi\\/validate\",\"App\\\\Http\\\\Controllers\\\\absenqrController@validateScan\"]', 'count', 2.00, NULL),
(1724, 1786637460, 60, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 1.00, NULL),
(1725, 1786637460, 60, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 1.00, NULL),
(1732, 1786637460, 60, 'slow_request', '[\"POST\",\"\\/absensi\\/validate\",\"App\\\\Http\\\\Controllers\\\\absenqrController@validateScan\"]', 'max', 1144.00, NULL),
(1733, 1786637160, 360, 'slow_request', '[\"POST\",\"\\/absensi\\/validate\",\"App\\\\Http\\\\Controllers\\\\absenqrController@validateScan\"]', 'max', 1144.00, NULL),
(1734, 1786636800, 1440, 'slow_request', '[\"POST\",\"\\/absensi\\/validate\",\"App\\\\Http\\\\Controllers\\\\absenqrController@validateScan\"]', 'max', 1615.00, NULL),
(1735, 1786629600, 10080, 'slow_request', '[\"POST\",\"\\/absensi\\/validate\",\"App\\\\Http\\\\Controllers\\\\absenqrController@validateScan\"]', 'max', 1615.00, NULL);
INSERT INTO `pulse_aggregates` (`id`, `bucket`, `period`, `type`, `key`, `aggregate`, `value`, `count`) VALUES
(1736, 1786637520, 60, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'count', 1.00, NULL),
(1737, 1786637520, 360, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'count', 1.00, NULL),
(1738, 1786637520, 60, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 1.00, NULL),
(1739, 1786637520, 360, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 1.00, NULL),
(1740, 1786637520, 60, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 2.00, NULL),
(1741, 1786637520, 360, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 2.00, NULL),
(1748, 1786637520, 60, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'max', 1596.00, NULL),
(1749, 1786637520, 360, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'max', 1596.00, NULL),
(1756, 1786637700, 60, 'slow_request', '[\"POST\",\"\\/absensi\\/validate\",\"App\\\\Http\\\\Controllers\\\\absenqrController@validateScan\"]', 'count', 1.00, NULL),
(1757, 1786637520, 360, 'slow_request', '[\"POST\",\"\\/absensi\\/validate\",\"App\\\\Http\\\\Controllers\\\\absenqrController@validateScan\"]', 'count', 1.00, NULL),
(1758, 1786637700, 60, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 1.00, NULL),
(1759, 1786637520, 360, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 1.00, NULL),
(1760, 1786637700, 60, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 1.00, NULL),
(1761, 1786637520, 360, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 1.00, NULL),
(1762, 1786637700, 60, 'exception', '[\"ErrorException\",\"app\\\\Http\\\\Controllers\\\\absenqrController.php:221\"]', 'count', 1.00, NULL),
(1763, 1786637520, 360, 'exception', '[\"ErrorException\",\"app\\\\Http\\\\Controllers\\\\absenqrController.php:221\"]', 'count', 1.00, NULL),
(1764, 1786636800, 1440, 'exception', '[\"ErrorException\",\"app\\\\Http\\\\Controllers\\\\absenqrController.php:221\"]', 'count', 1.00, NULL),
(1765, 1786629600, 10080, 'exception', '[\"ErrorException\",\"app\\\\Http\\\\Controllers\\\\absenqrController.php:221\"]', 'count', 1.00, NULL),
(1772, 1786637700, 60, 'slow_request', '[\"POST\",\"\\/absensi\\/validate\",\"App\\\\Http\\\\Controllers\\\\absenqrController@validateScan\"]', 'max', 1615.00, NULL),
(1773, 1786637520, 360, 'slow_request', '[\"POST\",\"\\/absensi\\/validate\",\"App\\\\Http\\\\Controllers\\\\absenqrController@validateScan\"]', 'max', 1615.00, NULL),
(1774, 1786637700, 60, 'exception', '[\"ErrorException\",\"app\\\\Http\\\\Controllers\\\\absenqrController.php:221\"]', 'max', 1786637749.00, NULL),
(1775, 1786637520, 360, 'exception', '[\"ErrorException\",\"app\\\\Http\\\\Controllers\\\\absenqrController.php:221\"]', 'max', 1786637749.00, NULL),
(1776, 1786636800, 1440, 'exception', '[\"ErrorException\",\"app\\\\Http\\\\Controllers\\\\absenqrController.php:221\"]', 'max', 1786637749.00, NULL),
(1777, 1786629600, 10080, 'exception', '[\"ErrorException\",\"app\\\\Http\\\\Controllers\\\\absenqrController.php:221\"]', 'max', 1786637749.00, NULL),
(1780, 1786638000, 60, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 1.00, NULL),
(1781, 1786637880, 360, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 1.00, NULL),
(1784, 1786638240, 60, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 5.00, NULL),
(1785, 1786638240, 360, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 15.00, NULL),
(1786, 1786638240, 1440, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 15.00, NULL),
(1804, 1786638360, 60, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 5.00, NULL),
(1812, 1786638360, 60, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 2.00, NULL),
(1813, 1786638240, 360, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 2.00, NULL),
(1814, 1786638240, 1440, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 2.00, NULL),
(1828, 1786638360, 60, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'count', 1.00, NULL),
(1829, 1786638240, 360, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'count', 1.00, NULL),
(1830, 1786638240, 1440, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'count', 1.00, NULL),
(1831, 1786638360, 60, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 1.00, NULL),
(1832, 1786638240, 360, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 1.00, NULL),
(1833, 1786638240, 1440, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 1.00, NULL),
(1840, 1786638360, 60, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'max', 1660.00, NULL),
(1841, 1786638240, 360, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'max', 1660.00, NULL),
(1842, 1786638240, 1440, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'max', 1660.00, NULL),
(1844, 1786638420, 60, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 1.00, NULL),
(1848, 1786638540, 60, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 4.00, NULL),
(1864, 1786671420, 60, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'count', 1.00, NULL),
(1865, 1786671360, 360, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'count', 1.00, NULL),
(1866, 1786671360, 1440, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'count', 2.00, NULL),
(1867, 1786669920, 10080, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'count', 4.00, NULL),
(1868, 1786671420, 60, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 2.00, NULL),
(1869, 1786671360, 360, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 3.00, NULL),
(1870, 1786671360, 1440, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 7.00, NULL),
(1871, 1786669920, 10080, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 13.00, NULL),
(1872, 1786671420, 60, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 2.00, NULL),
(1873, 1786671360, 360, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 13.00, NULL),
(1874, 1786671360, 1440, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 27.00, NULL),
(1875, 1786669920, 10080, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 47.00, NULL),
(1876, 1786671420, 60, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'max', 1780.00, NULL),
(1877, 1786671360, 360, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'max', 1780.00, NULL),
(1878, 1786671360, 1440, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'max', 4451.00, NULL),
(1879, 1786669920, 10080, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'max', 4451.00, NULL),
(1880, 1786671420, 60, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'count', 1.00, NULL),
(1881, 1786671360, 360, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'count', 1.00, NULL),
(1882, 1786671360, 1440, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'count', 2.00, NULL),
(1883, 1786669920, 10080, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'count', 3.00, NULL),
(1892, 1786671420, 60, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'max', 1258.00, NULL),
(1893, 1786671360, 360, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'max', 1258.00, NULL),
(1894, 1786671360, 1440, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'max', 5959.00, NULL),
(1895, 1786669920, 10080, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'max', 5959.00, NULL),
(1896, 1786671480, 60, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 6.00, NULL),
(1908, 1786671480, 60, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 'count', 1.00, NULL),
(1909, 1786671360, 360, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 'count', 1.00, NULL),
(1910, 1786671360, 1440, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 'count', 1.00, NULL),
(1911, 1786669920, 10080, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 'count', 2.00, NULL),
(1912, 1786671480, 60, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 1.00, NULL),
(1920, 1786671480, 60, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 'max', 1073.00, NULL),
(1921, 1786671360, 360, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 'max', 1073.00, NULL),
(1922, 1786671360, 1440, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 'max', 1073.00, NULL),
(1923, 1786669920, 10080, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 'max', 1073.00, NULL),
(1932, 1786671540, 60, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 5.00, NULL),
(1952, 1786672320, 60, 'slow_request', '[\"GET\",\"\\/absensi-harian\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@index\"]', 'count', 1.00, NULL),
(1953, 1786672080, 360, 'slow_request', '[\"GET\",\"\\/absensi-harian\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@index\"]', 'count', 1.00, NULL),
(1954, 1786671360, 1440, 'slow_request', '[\"GET\",\"\\/absensi-harian\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@index\"]', 'count', 1.00, NULL),
(1955, 1786669920, 10080, 'slow_request', '[\"GET\",\"\\/absensi-harian\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@index\"]', 'count', 1.00, NULL),
(1956, 1786672320, 60, 'slow_request', '[\"GET\",\"\\/absensi-harian\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@index\"]', 'max', 38879.00, NULL),
(1957, 1786672080, 360, 'slow_request', '[\"GET\",\"\\/absensi-harian\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@index\"]', 'max', 38879.00, NULL),
(1958, 1786671360, 1440, 'slow_request', '[\"GET\",\"\\/absensi-harian\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@index\"]', 'max', 38879.00, NULL),
(1959, 1786669920, 10080, 'slow_request', '[\"GET\",\"\\/absensi-harian\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@index\"]', 'max', 38879.00, NULL),
(1960, 1786672320, 60, 'slow_request', '[\"GET\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@login\"]', 'count', 1.00, NULL),
(1961, 1786672080, 360, 'slow_request', '[\"GET\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@login\"]', 'count', 1.00, NULL),
(1962, 1786671360, 1440, 'slow_request', '[\"GET\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@login\"]', 'count', 1.00, NULL),
(1963, 1786669920, 10080, 'slow_request', '[\"GET\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@login\"]', 'count', 1.00, NULL),
(1964, 1786672320, 60, 'slow_request', '[\"GET\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@login\"]', 'max', 2280.00, NULL),
(1965, 1786672080, 360, 'slow_request', '[\"GET\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@login\"]', 'max', 2280.00, NULL),
(1966, 1786671360, 1440, 'slow_request', '[\"GET\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@login\"]', 'max', 2280.00, NULL),
(1967, 1786669920, 10080, 'slow_request', '[\"GET\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@login\"]', 'max', 2280.00, NULL),
(1968, 1786672500, 60, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'count', 1.00, NULL),
(1969, 1786672440, 360, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'count', 1.00, NULL),
(1970, 1786672500, 60, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 2.00, NULL),
(1971, 1786672440, 360, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 4.00, NULL),
(1972, 1786672500, 60, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 2.00, NULL),
(1973, 1786672440, 360, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 14.00, NULL),
(1980, 1786672500, 60, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'max', 4451.00, NULL),
(1981, 1786672440, 360, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'max', 4451.00, NULL),
(1984, 1786672500, 60, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'count', 1.00, NULL),
(1985, 1786672440, 360, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'count', 1.00, NULL),
(1996, 1786672500, 60, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'max', 5959.00, NULL),
(1997, 1786672440, 360, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'max', 5959.00, NULL),
(2000, 1786672560, 60, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'count', 1.00, NULL),
(2001, 1786672440, 360, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'count', 1.00, NULL),
(2002, 1786671360, 1440, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'count', 1.00, NULL),
(2003, 1786669920, 10080, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'count', 1.00, NULL),
(2004, 1786672560, 60, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 2.00, NULL),
(2005, 1786672560, 60, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 12.00, NULL),
(2012, 1786672560, 60, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'max', 2886.00, NULL),
(2013, 1786672440, 360, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'max', 2886.00, NULL),
(2014, 1786671360, 1440, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'max', 2886.00, NULL),
(2015, 1786669920, 10080, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 'max', 2886.00, NULL),
(2056, 1786672560, 60, 'slow_request', '[\"POST\",\"\\/absensi\\/filter\",\"App\\\\Http\\\\Controllers\\\\absensiController@filter\"]', 'count', 1.00, NULL),
(2057, 1786672440, 360, 'slow_request', '[\"POST\",\"\\/absensi\\/filter\",\"App\\\\Http\\\\Controllers\\\\absensiController@filter\"]', 'count', 1.00, NULL),
(2058, 1786671360, 1440, 'slow_request', '[\"POST\",\"\\/absensi\\/filter\",\"App\\\\Http\\\\Controllers\\\\absensiController@filter\"]', 'count', 1.00, NULL),
(2059, 1786669920, 10080, 'slow_request', '[\"POST\",\"\\/absensi\\/filter\",\"App\\\\Http\\\\Controllers\\\\absensiController@filter\"]', 'count', 2.00, NULL),
(2068, 1786672560, 60, 'slow_request', '[\"POST\",\"\\/absensi\\/filter\",\"App\\\\Http\\\\Controllers\\\\absensiController@filter\"]', 'max', 1023.00, NULL),
(2069, 1786672440, 360, 'slow_request', '[\"POST\",\"\\/absensi\\/filter\",\"App\\\\Http\\\\Controllers\\\\absensiController@filter\"]', 'max', 1023.00, NULL),
(2070, 1786671360, 1440, 'slow_request', '[\"POST\",\"\\/absensi\\/filter\",\"App\\\\Http\\\\Controllers\\\\absensiController@filter\"]', 'max', 1023.00, NULL),
(2071, 1786669920, 10080, 'slow_request', '[\"POST\",\"\\/absensi\\/filter\",\"App\\\\Http\\\\Controllers\\\\absensiController@filter\"]', 'max', 1067.00, NULL),
(2072, 1786673940, 60, 'slow_request', '[\"POST\",\"\\/absensi\\/filter\",\"App\\\\Http\\\\Controllers\\\\absensiController@filter\"]', 'count', 1.00, NULL),
(2073, 1786673880, 360, 'slow_request', '[\"POST\",\"\\/absensi\\/filter\",\"App\\\\Http\\\\Controllers\\\\absensiController@filter\"]', 'count', 1.00, NULL),
(2074, 1786672800, 1440, 'slow_request', '[\"POST\",\"\\/absensi\\/filter\",\"App\\\\Http\\\\Controllers\\\\absensiController@filter\"]', 'count', 1.00, NULL),
(2075, 1786673940, 60, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 1.00, NULL),
(2076, 1786673880, 360, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 1.00, NULL),
(2077, 1786672800, 1440, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 1.00, NULL),
(2078, 1786673940, 60, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 2.00, NULL),
(2079, 1786673880, 360, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 2.00, NULL),
(2080, 1786672800, 1440, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 2.00, NULL),
(2084, 1786673940, 60, 'slow_request', '[\"POST\",\"\\/absensi\\/filter\",\"App\\\\Http\\\\Controllers\\\\absensiController@filter\"]', 'max', 1067.00, NULL),
(2085, 1786673880, 360, 'slow_request', '[\"POST\",\"\\/absensi\\/filter\",\"App\\\\Http\\\\Controllers\\\\absensiController@filter\"]', 'max', 1067.00, NULL),
(2086, 1786672800, 1440, 'slow_request', '[\"POST\",\"\\/absensi\\/filter\",\"App\\\\Http\\\\Controllers\\\\absensiController@filter\"]', 'max', 1067.00, NULL),
(2092, 1786674000, 60, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'count', 1.00, NULL),
(2093, 1786673880, 360, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'count', 1.00, NULL),
(2094, 1786672800, 1440, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'count', 1.00, NULL),
(2095, 1786674000, 60, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 2.00, NULL),
(2096, 1786673880, 360, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 5.00, NULL),
(2097, 1786672800, 1440, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 5.00, NULL),
(2098, 1786669920, 10080, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 11.00, NULL),
(2099, 1786674000, 60, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 2.00, NULL),
(2100, 1786673880, 360, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 6.00, NULL),
(2101, 1786672800, 1440, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 6.00, NULL),
(2102, 1786669920, 10080, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 25.00, NULL),
(2104, 1786674000, 60, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'max', 1033.00, NULL),
(2105, 1786673880, 360, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'max', 1033.00, NULL),
(2106, 1786672800, 1440, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'max', 1033.00, NULL),
(2108, 1786674000, 60, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'count', 1.00, NULL),
(2109, 1786673880, 360, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'count', 1.00, NULL),
(2110, 1786672800, 1440, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'count', 1.00, NULL),
(2120, 1786674000, 60, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'max', 1006.00, NULL),
(2121, 1786673880, 360, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'max', 1006.00, NULL),
(2122, 1786672800, 1440, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 'max', 1006.00, NULL),
(2124, 1786674120, 60, 'slow_request', '[\"GET\",\"\\/qr-guru\\/{id}\\/download\",\"App\\\\Http\\\\Controllers\\\\QrGuruController@downloadQR\"]', 'count', 1.00, NULL),
(2125, 1786673880, 360, 'slow_request', '[\"GET\",\"\\/qr-guru\\/{id}\\/download\",\"App\\\\Http\\\\Controllers\\\\QrGuruController@downloadQR\"]', 'count', 1.00, NULL),
(2126, 1786672800, 1440, 'slow_request', '[\"GET\",\"\\/qr-guru\\/{id}\\/download\",\"App\\\\Http\\\\Controllers\\\\QrGuruController@downloadQR\"]', 'count', 1.00, NULL),
(2127, 1786669920, 10080, 'slow_request', '[\"GET\",\"\\/qr-guru\\/{id}\\/download\",\"App\\\\Http\\\\Controllers\\\\QrGuruController@downloadQR\"]', 'count', 1.00, NULL),
(2128, 1786674120, 60, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 1.00, NULL),
(2129, 1786674120, 60, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 1.00, NULL),
(2136, 1786674120, 60, 'slow_request', '[\"GET\",\"\\/qr-guru\\/{id}\\/download\",\"App\\\\Http\\\\Controllers\\\\QrGuruController@downloadQR\"]', 'max', 3582.00, NULL),
(2137, 1786673880, 360, 'slow_request', '[\"GET\",\"\\/qr-guru\\/{id}\\/download\",\"App\\\\Http\\\\Controllers\\\\QrGuruController@downloadQR\"]', 'max', 3582.00, NULL),
(2138, 1786672800, 1440, 'slow_request', '[\"GET\",\"\\/qr-guru\\/{id}\\/download\",\"App\\\\Http\\\\Controllers\\\\QrGuruController@downloadQR\"]', 'max', 3582.00, NULL),
(2139, 1786669920, 10080, 'slow_request', '[\"GET\",\"\\/qr-guru\\/{id}\\/download\",\"App\\\\Http\\\\Controllers\\\\QrGuruController@downloadQR\"]', 'max', 3582.00, NULL),
(2140, 1786674180, 60, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/validasi\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@validateScanGuru\"]', 'count', 1.00, NULL),
(2141, 1786673880, 360, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/validasi\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@validateScanGuru\"]', 'count', 1.00, NULL),
(2142, 1786672800, 1440, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/validasi\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@validateScanGuru\"]', 'count', 1.00, NULL),
(2143, 1786669920, 10080, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/validasi\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@validateScanGuru\"]', 'count', 1.00, NULL),
(2144, 1786674180, 60, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 2.00, NULL),
(2145, 1786674180, 60, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 3.00, NULL),
(2152, 1786674180, 60, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/validasi\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@validateScanGuru\"]', 'max', 1666.00, NULL),
(2153, 1786673880, 360, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/validasi\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@validateScanGuru\"]', 'max', 1666.00, NULL),
(2154, 1786672800, 1440, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/validasi\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@validateScanGuru\"]', 'max', 1666.00, NULL),
(2155, 1786669920, 10080, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/validasi\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@validateScanGuru\"]', 'max', 1666.00, NULL),
(2156, 1786674180, 60, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/datang\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@absenDatang\"]', 'count', 1.00, NULL),
(2157, 1786673880, 360, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/datang\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@absenDatang\"]', 'count', 1.00, NULL),
(2158, 1786672800, 1440, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/datang\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@absenDatang\"]', 'count', 1.00, NULL),
(2159, 1786669920, 10080, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/datang\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@absenDatang\"]', 'count', 1.00, NULL),
(2168, 1786674180, 60, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/datang\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@absenDatang\"]', 'max', 3771.00, NULL),
(2169, 1786673880, 360, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/datang\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@absenDatang\"]', 'max', 3771.00, NULL),
(2170, 1786672800, 1440, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/datang\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@absenDatang\"]', 'max', 3771.00, NULL),
(2171, 1786669920, 10080, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/datang\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@absenDatang\"]', 'max', 3771.00, NULL),
(2176, 1786674240, 60, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'count', 1.00, NULL),
(2177, 1786674240, 360, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'count', 1.00, NULL),
(2178, 1786674240, 1440, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'count', 1.00, NULL),
(2179, 1786674240, 60, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 1.00, NULL),
(2180, 1786674240, 360, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 5.00, NULL),
(2181, 1786674240, 1440, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 5.00, NULL),
(2182, 1786674240, 60, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 7.00, NULL),
(2183, 1786674240, 360, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 18.00, NULL),
(2184, 1786674240, 1440, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 18.00, NULL),
(2188, 1786674240, 60, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'max', 1361.00, NULL),
(2189, 1786674240, 360, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'max', 1361.00, NULL),
(2190, 1786674240, 1440, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 'max', 1361.00, NULL),
(2196, 1786674240, 60, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 'count', 1.00, NULL),
(2197, 1786674240, 360, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 'count', 1.00, NULL),
(2198, 1786674240, 1440, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 'count', 1.00, NULL),
(2199, 1786669920, 10080, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 'count', 1.00, NULL),
(2200, 1786674240, 60, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 1.00, NULL),
(2201, 1786674240, 360, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 6.00, NULL),
(2202, 1786674240, 1440, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 6.00, NULL),
(2203, 1786674240, 60, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 2.00, NULL),
(2204, 1786674240, 360, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 19.00, NULL),
(2205, 1786674240, 1440, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 19.00, NULL),
(2208, 1786674240, 60, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 'max', 2965.00, NULL),
(2209, 1786674240, 360, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 'max', 2965.00, NULL),
(2210, 1786674240, 1440, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 'max', 2965.00, NULL),
(2211, 1786669920, 10080, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 'max', 2965.00, NULL),
(2236, 1786674300, 60, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 4.00, NULL),
(2240, 1786674300, 60, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 4.00, NULL),
(2256, 1786674300, 60, 'slow_request', '[\"GET\",\"\\/ruangan\",\"App\\\\Http\\\\Controllers\\\\RuanganController@index\"]', 'count', 1.00, NULL),
(2257, 1786674240, 360, 'slow_request', '[\"GET\",\"\\/ruangan\",\"App\\\\Http\\\\Controllers\\\\RuanganController@index\"]', 'count', 1.00, NULL),
(2258, 1786674240, 1440, 'slow_request', '[\"GET\",\"\\/ruangan\",\"App\\\\Http\\\\Controllers\\\\RuanganController@index\"]', 'count', 1.00, NULL),
(2259, 1786669920, 10080, 'slow_request', '[\"GET\",\"\\/ruangan\",\"App\\\\Http\\\\Controllers\\\\RuanganController@index\"]', 'count', 1.00, NULL),
(2260, 1786674300, 60, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 3.00, NULL),
(2268, 1786674300, 60, 'slow_request', '[\"GET\",\"\\/ruangan\",\"App\\\\Http\\\\Controllers\\\\RuanganController@index\"]', 'max', 1401.00, NULL),
(2269, 1786674240, 360, 'slow_request', '[\"GET\",\"\\/ruangan\",\"App\\\\Http\\\\Controllers\\\\RuanganController@index\"]', 'max', 1401.00, NULL),
(2270, 1786674240, 1440, 'slow_request', '[\"GET\",\"\\/ruangan\",\"App\\\\Http\\\\Controllers\\\\RuanganController@index\"]', 'max', 1401.00, NULL),
(2271, 1786669920, 10080, 'slow_request', '[\"GET\",\"\\/ruangan\",\"App\\\\Http\\\\Controllers\\\\RuanganController@index\"]', 'max', 1401.00, NULL),
(2272, 1786674300, 60, 'slow_request', '[\"POST\",\"\\/ruangan\\/filter\",\"App\\\\Http\\\\Controllers\\\\RuanganController@filter\"]', 'count', 1.00, NULL),
(2273, 1786674240, 360, 'slow_request', '[\"POST\",\"\\/ruangan\\/filter\",\"App\\\\Http\\\\Controllers\\\\RuanganController@filter\"]', 'count', 1.00, NULL),
(2274, 1786674240, 1440, 'slow_request', '[\"POST\",\"\\/ruangan\\/filter\",\"App\\\\Http\\\\Controllers\\\\RuanganController@filter\"]', 'count', 1.00, NULL),
(2275, 1786669920, 10080, 'slow_request', '[\"POST\",\"\\/ruangan\\/filter\",\"App\\\\Http\\\\Controllers\\\\RuanganController@filter\"]', 'count', 1.00, NULL),
(2284, 1786674300, 60, 'slow_request', '[\"POST\",\"\\/ruangan\\/filter\",\"App\\\\Http\\\\Controllers\\\\RuanganController@filter\"]', 'max', 1232.00, NULL),
(2285, 1786674240, 360, 'slow_request', '[\"POST\",\"\\/ruangan\\/filter\",\"App\\\\Http\\\\Controllers\\\\RuanganController@filter\"]', 'max', 1232.00, NULL),
(2286, 1786674240, 1440, 'slow_request', '[\"POST\",\"\\/ruangan\\/filter\",\"App\\\\Http\\\\Controllers\\\\RuanganController@filter\"]', 'max', 1232.00, NULL),
(2287, 1786669920, 10080, 'slow_request', '[\"POST\",\"\\/ruangan\\/filter\",\"App\\\\Http\\\\Controllers\\\\RuanganController@filter\"]', 'max', 1232.00, NULL),
(2288, 1786674300, 60, 'slow_request', '[\"GET\",\"\\/qr-kelas\\/{id}\\/download\",\"App\\\\Http\\\\Controllers\\\\QrKelasController@downloadQR\"]', 'count', 1.00, NULL),
(2289, 1786674240, 360, 'slow_request', '[\"GET\",\"\\/qr-kelas\\/{id}\\/download\",\"App\\\\Http\\\\Controllers\\\\QrKelasController@downloadQR\"]', 'count', 1.00, NULL),
(2290, 1786674240, 1440, 'slow_request', '[\"GET\",\"\\/qr-kelas\\/{id}\\/download\",\"App\\\\Http\\\\Controllers\\\\QrKelasController@downloadQR\"]', 'count', 1.00, NULL),
(2291, 1786669920, 10080, 'slow_request', '[\"GET\",\"\\/qr-kelas\\/{id}\\/download\",\"App\\\\Http\\\\Controllers\\\\QrKelasController@downloadQR\"]', 'count', 1.00, NULL),
(2300, 1786674300, 60, 'slow_request', '[\"GET\",\"\\/qr-kelas\\/{id}\\/download\",\"App\\\\Http\\\\Controllers\\\\QrKelasController@downloadQR\"]', 'max', 2055.00, NULL),
(2301, 1786674240, 360, 'slow_request', '[\"GET\",\"\\/qr-kelas\\/{id}\\/download\",\"App\\\\Http\\\\Controllers\\\\QrKelasController@downloadQR\"]', 'max', 2055.00, NULL),
(2302, 1786674240, 1440, 'slow_request', '[\"GET\",\"\\/qr-kelas\\/{id}\\/download\",\"App\\\\Http\\\\Controllers\\\\QrKelasController@downloadQR\"]', 'max', 2055.00, NULL),
(2303, 1786669920, 10080, 'slow_request', '[\"GET\",\"\\/qr-kelas\\/{id}\\/download\",\"App\\\\Http\\\\Controllers\\\\QrKelasController@downloadQR\"]', 'max', 2055.00, NULL),
(2304, 1786674360, 60, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'count', 1.00, NULL),
(2305, 1786674240, 360, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'count', 1.00, NULL),
(2306, 1786674240, 1440, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'count', 1.00, NULL),
(2307, 1786669920, 10080, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'count', 1.00, NULL),
(2308, 1786674360, 60, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 2.00, NULL),
(2309, 1786674360, 60, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 5.00, NULL),
(2316, 1786674360, 60, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'max', 1358.00, NULL),
(2317, 1786674240, 360, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'max', 1358.00, NULL),
(2318, 1786674240, 1440, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'max', 1358.00, NULL),
(2319, 1786669920, 10080, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 'max', 1358.00, NULL),
(2324, 1786674360, 60, 'slow_request', '[\"POST\",\"\\/absensi\\/scan\",\"App\\\\Http\\\\Controllers\\\\absenqrController@scanKelas\"]', 'count', 1.00, NULL),
(2325, 1786674240, 360, 'slow_request', '[\"POST\",\"\\/absensi\\/scan\",\"App\\\\Http\\\\Controllers\\\\absenqrController@scanKelas\"]', 'count', 1.00, NULL),
(2326, 1786674240, 1440, 'slow_request', '[\"POST\",\"\\/absensi\\/scan\",\"App\\\\Http\\\\Controllers\\\\absenqrController@scanKelas\"]', 'count', 1.00, NULL),
(2327, 1786669920, 10080, 'slow_request', '[\"POST\",\"\\/absensi\\/scan\",\"App\\\\Http\\\\Controllers\\\\absenqrController@scanKelas\"]', 'count', 1.00, NULL),
(2336, 1786674360, 60, 'slow_request', '[\"POST\",\"\\/absensi\\/scan\",\"App\\\\Http\\\\Controllers\\\\absenqrController@scanKelas\"]', 'max', 9422.00, NULL),
(2337, 1786674240, 360, 'slow_request', '[\"POST\",\"\\/absensi\\/scan\",\"App\\\\Http\\\\Controllers\\\\absenqrController@scanKelas\"]', 'max', 9422.00, NULL),
(2338, 1786674240, 1440, 'slow_request', '[\"POST\",\"\\/absensi\\/scan\",\"App\\\\Http\\\\Controllers\\\\absenqrController@scanKelas\"]', 'max', 9422.00, NULL),
(2339, 1786669920, 10080, 'slow_request', '[\"POST\",\"\\/absensi\\/scan\",\"App\\\\Http\\\\Controllers\\\\absenqrController@scanKelas\"]', 'max', 9422.00, NULL),
(2348, 1786674420, 60, 'slow_request', '[\"GET\",\"\\/rekap-absensi\\/guru\",\"App\\\\Http\\\\Controllers\\\\GajiController@dindex\"]', 'count', 1.00, NULL),
(2349, 1786674240, 360, 'slow_request', '[\"GET\",\"\\/rekap-absensi\\/guru\",\"App\\\\Http\\\\Controllers\\\\GajiController@dindex\"]', 'count', 1.00, NULL),
(2350, 1786674240, 1440, 'slow_request', '[\"GET\",\"\\/rekap-absensi\\/guru\",\"App\\\\Http\\\\Controllers\\\\GajiController@dindex\"]', 'count', 1.00, NULL),
(2351, 1786669920, 10080, 'slow_request', '[\"GET\",\"\\/rekap-absensi\\/guru\",\"App\\\\Http\\\\Controllers\\\\GajiController@dindex\"]', 'count', 1.00, NULL),
(2352, 1786674420, 60, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 3.00, NULL),
(2353, 1786674420, 60, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 8.00, NULL),
(2360, 1786674420, 60, 'slow_request', '[\"GET\",\"\\/rekap-absensi\\/guru\",\"App\\\\Http\\\\Controllers\\\\GajiController@dindex\"]', 'max', 1314.00, NULL),
(2361, 1786674240, 360, 'slow_request', '[\"GET\",\"\\/rekap-absensi\\/guru\",\"App\\\\Http\\\\Controllers\\\\GajiController@dindex\"]', 'max', 1314.00, NULL),
(2362, 1786674240, 1440, 'slow_request', '[\"GET\",\"\\/rekap-absensi\\/guru\",\"App\\\\Http\\\\Controllers\\\\GajiController@dindex\"]', 'max', 1314.00, NULL),
(2363, 1786669920, 10080, 'slow_request', '[\"GET\",\"\\/rekap-absensi\\/guru\",\"App\\\\Http\\\\Controllers\\\\GajiController@dindex\"]', 'max', 1314.00, NULL),
(2380, 1786674420, 60, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 'count', 1.00, NULL),
(2381, 1786674240, 360, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 'count', 1.00, NULL),
(2382, 1786674240, 1440, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 'count', 1.00, NULL),
(2392, 1786674420, 60, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 'max', 1068.00, NULL),
(2393, 1786674240, 360, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 'max', 1068.00, NULL),
(2394, 1786674240, 1440, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 'max', 1068.00, NULL),
(2400, 1786674420, 60, 'slow_request', '[\"GET\",\"\\/gaji\\/slip-gaji\\/{guru_id}\\/slip\\/{bulan}\\/{tahun}\",\"App\\\\Http\\\\Controllers\\\\gajiansController@getDataGuru\"]', 'count', 1.00, NULL),
(2401, 1786674240, 360, 'slow_request', '[\"GET\",\"\\/gaji\\/slip-gaji\\/{guru_id}\\/slip\\/{bulan}\\/{tahun}\",\"App\\\\Http\\\\Controllers\\\\gajiansController@getDataGuru\"]', 'count', 1.00, NULL),
(2402, 1786674240, 1440, 'slow_request', '[\"GET\",\"\\/gaji\\/slip-gaji\\/{guru_id}\\/slip\\/{bulan}\\/{tahun}\",\"App\\\\Http\\\\Controllers\\\\gajiansController@getDataGuru\"]', 'count', 1.00, NULL),
(2403, 1786669920, 10080, 'slow_request', '[\"GET\",\"\\/gaji\\/slip-gaji\\/{guru_id}\\/slip\\/{bulan}\\/{tahun}\",\"App\\\\Http\\\\Controllers\\\\gajiansController@getDataGuru\"]', 'count', 1.00, NULL),
(2412, 1786674420, 60, 'slow_request', '[\"GET\",\"\\/gaji\\/slip-gaji\\/{guru_id}\\/slip\\/{bulan}\\/{tahun}\",\"App\\\\Http\\\\Controllers\\\\gajiansController@getDataGuru\"]', 'max', 1426.00, NULL),
(2413, 1786674240, 360, 'slow_request', '[\"GET\",\"\\/gaji\\/slip-gaji\\/{guru_id}\\/slip\\/{bulan}\\/{tahun}\",\"App\\\\Http\\\\Controllers\\\\gajiansController@getDataGuru\"]', 'max', 1426.00, NULL),
(2414, 1786674240, 1440, 'slow_request', '[\"GET\",\"\\/gaji\\/slip-gaji\\/{guru_id}\\/slip\\/{bulan}\\/{tahun}\",\"App\\\\Http\\\\Controllers\\\\gajiansController@getDataGuru\"]', 'max', 1426.00, NULL),
(2415, 1786669920, 10080, 'slow_request', '[\"GET\",\"\\/gaji\\/slip-gaji\\/{guru_id}\\/slip\\/{bulan}\\/{tahun}\",\"App\\\\Http\\\\Controllers\\\\gajiansController@getDataGuru\"]', 'max', 1426.00, NULL),
(2416, 1786674480, 60, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 2.00, NULL),
(2424, 1786674540, 60, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 5.00, NULL),
(2428, 1786674540, 60, 'slow_request', '[\"GET\",\"\\/guru\",\"App\\\\Http\\\\Controllers\\\\guruController@index\"]', 'count', 1.00, NULL),
(2429, 1786674240, 360, 'slow_request', '[\"GET\",\"\\/guru\",\"App\\\\Http\\\\Controllers\\\\guruController@index\"]', 'count', 1.00, NULL),
(2430, 1786674240, 1440, 'slow_request', '[\"GET\",\"\\/guru\",\"App\\\\Http\\\\Controllers\\\\guruController@index\"]', 'count', 1.00, NULL),
(2431, 1786669920, 10080, 'slow_request', '[\"GET\",\"\\/guru\",\"App\\\\Http\\\\Controllers\\\\guruController@index\"]', 'count', 1.00, NULL),
(2432, 1786674540, 60, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 1.00, NULL),
(2440, 1786674540, 60, 'slow_request', '[\"GET\",\"\\/guru\",\"App\\\\Http\\\\Controllers\\\\guruController@index\"]', 'max', 1107.00, NULL),
(2441, 1786674240, 360, 'slow_request', '[\"GET\",\"\\/guru\",\"App\\\\Http\\\\Controllers\\\\guruController@index\"]', 'max', 1107.00, NULL),
(2442, 1786674240, 1440, 'slow_request', '[\"GET\",\"\\/guru\",\"App\\\\Http\\\\Controllers\\\\guruController@index\"]', 'max', 1107.00, NULL),
(2443, 1786669920, 10080, 'slow_request', '[\"GET\",\"\\/guru\",\"App\\\\Http\\\\Controllers\\\\guruController@index\"]', 'max', 1107.00, NULL),
(2453, 1796800500, 60, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 3.00, NULL),
(2454, 1796800320, 360, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 3.00, NULL),
(2455, 1796800320, 1440, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 3.00, NULL),
(2456, 1796800320, 10080, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', 'count', 3.00, NULL),
(2465, 1796800560, 60, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 2.00, NULL),
(2466, 1796800320, 360, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 2.00, NULL),
(2467, 1796800320, 1440, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 3.00, NULL),
(2468, 1796800320, 10080, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 3.00, NULL),
(2473, 1796800680, 60, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 1.00, NULL),
(2474, 1796800680, 360, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', 'count', 1.00, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pulse_entries`
--

CREATE TABLE `pulse_entries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `timestamp` int(10) UNSIGNED NOT NULL,
  `type` varchar(255) NOT NULL,
  `key` mediumtext NOT NULL,
  `key_hash` binary(16) GENERATED ALWAYS AS (unhex(md5(`key`))) VIRTUAL,
  `value` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pulse_entries`
--

INSERT INTO `pulse_entries` (`id`, `timestamp`, `type`, `key`, `value`) VALUES
(337, 1786636410, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 8845),
(338, 1786636420, 'slow_request', '[\"GET\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@login\"]', 1495),
(339, 1786636437, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 3531),
(340, 1786636437, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(341, 1786636437, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(342, 1786636440, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 1309),
(343, 1786636440, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(344, 1786636440, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(345, 1786636475, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/validasi\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@validateScanGuru\"]', 4552),
(346, 1786636475, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(347, 1786636475, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(348, 1786636492, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 3752),
(349, 1786636492, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(350, 1786636492, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(351, 1786636497, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(352, 1786636500, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(353, 1786636508, 'slow_request', '[\"GET\",\"\\/absensi-harian\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@index\"]', 2954),
(354, 1786636508, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(355, 1786636508, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(356, 1786636512, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(357, 1786636516, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(358, 1786636525, 'slow_request', '[\"GET\",\"\\/logout\",\"App\\\\Http\\\\Controllers\\\\AdminController@logout\"]', 1724),
(359, 1786636525, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(360, 1786636525, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(361, 1786636527, 'slow_request', '[\"GET\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@login\"]', 1190),
(362, 1786636534, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 2215),
(363, 1786636534, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(364, 1786636534, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(365, 1786636537, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 1729),
(366, 1786636537, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(367, 1786636537, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(368, 1786636553, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(369, 1786636577, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(370, 1786636609, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(371, 1786636623, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(372, 1786636631, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/datang\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@absenDatang\"]', 9423),
(373, 1786636631, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(374, 1786636631, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(375, 1786636642, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 1458),
(376, 1786636642, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(377, 1786636642, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(378, 1786636651, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 1896),
(379, 1786636651, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(380, 1786636651, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(381, 1786636657, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 6119),
(382, 1786636657, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(383, 1786636657, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(384, 1786636664, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(385, 1786636697, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 2528),
(386, 1786636708, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 2887),
(387, 1786636718, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(388, 1786636720, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 1406),
(389, 1786636720, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(390, 1786636720, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(391, 1786636727, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 1186),
(392, 1786636727, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(393, 1786636727, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(394, 1786636728, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(395, 1786636734, 'slow_request', '[\"GET\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@show\"]', 1166),
(396, 1786636734, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(397, 1786636734, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(398, 1786636749, 'slow_request', '[\"PUT\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@update\"]', 2405),
(399, 1786636749, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(400, 1786636749, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(401, 1786636752, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(402, 1786636753, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(403, 1786636771, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(404, 1786636774, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 1143),
(405, 1786636774, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(406, 1786636774, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(407, 1786636779, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(408, 1786636786, 'slow_request', '[\"POST\",\"\\/absensi\\/scan\",\"App\\\\Http\\\\Controllers\\\\absenqrController@scanKelas\"]', 13953),
(409, 1786636786, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(410, 1786636786, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(411, 1786636801, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(412, 1786636802, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(413, 1786636802, 'exception', '[\"Symfony\\\\Component\\\\Console\\\\Exception\\\\CommandNotFoundException\",\"vendor\\\\symfony\\\\console\\\\Application.php:766\"]', 1786636802),
(414, 1786636802, 'exception', '[\"Symfony\\\\Component\\\\Console\\\\Exception\\\\CommandNotFoundException\",\"vendor\\\\symfony\\\\console\\\\Application.php:766\"]', 1786636802),
(415, 1786636804, 'exception', '[\"Exception\",\"vendor\\\\laravel\\\\framework\\\\src\\\\Illuminate\\\\Console\\\\Scheduling\\\\ScheduleRunCommand.php:207\"]', 1786636804),
(416, 1786636804, 'exception', '[\"Exception\",\"vendor\\\\laravel\\\\framework\\\\src\\\\Illuminate\\\\Console\\\\Scheduling\\\\ScheduleRunCommand.php:207\"]', 1786636804),
(417, 1786636814, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 1413),
(418, 1786636814, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(419, 1786636814, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(420, 1786636816, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(421, 1786636820, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 1098),
(422, 1786636820, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(423, 1786636820, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(424, 1786636829, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(425, 1786636840, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 1499),
(426, 1786636840, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(427, 1786636840, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(428, 1786636846, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 1210),
(429, 1786636846, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(430, 1786636846, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(431, 1786636851, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(432, 1786636852, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(433, 1786636854, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(434, 1786636856, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(435, 1786636857, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(436, 1786636889, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 1434),
(437, 1786636889, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(438, 1786636889, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(439, 1786636891, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(440, 1786636892, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(441, 1786636893, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(442, 1786636896, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(443, 1786636897, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(444, 1786636899, 'slow_request', '[\"GET\",\"\\/rekap-absensi\\/guru\",\"App\\\\Http\\\\Controllers\\\\GajiController@dindex\"]', 2133),
(445, 1786636899, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(446, 1786636899, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(447, 1786636902, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(448, 1786636903, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(449, 1786636906, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(450, 1786636907, 'slow_request', '[\"POST\",\"\\/rekap\\/total\",\"App\\\\Http\\\\Controllers\\\\GajiController@rekapTotal\"]', 1093),
(451, 1786636907, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(452, 1786636907, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(453, 1786636915, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(454, 1786636916, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(455, 1786636922, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(456, 1786636923, 'slow_request', '[\"POST\",\"\\/rekap\\/total\",\"App\\\\Http\\\\Controllers\\\\GajiController@rekapTotal\"]', 1181),
(457, 1786636923, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(458, 1786636923, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(459, 1786636929, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 2038),
(460, 1786636929, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(461, 1786636929, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(462, 1786636931, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(463, 1786636950, 'slow_request', '[\"POST\",\"\\/gajians\\/filter\",\"App\\\\Http\\\\Controllers\\\\gajiansController@filter\"]', 1434),
(464, 1786636950, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(465, 1786636950, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(466, 1786636955, 'slow_request', '[\"GET\",\"\\/gaji\\/slip-gaji\\/{guru_id}\\/slip\\/{bulan}\\/{tahun}\",\"App\\\\Http\\\\Controllers\\\\gajiansController@getDataGuru\"]', 3725),
(467, 1786636955, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(468, 1786636955, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(469, 1786636980, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(470, 1786636983, 'slow_request', '[\"GET\",\"\\/gaji\\/slip-gaji\\/{guru_id}\\/slip\\/{bulan}\\/{tahun}\",\"App\\\\Http\\\\Controllers\\\\gajiansController@getDataGuru\"]', 1316),
(471, 1786636983, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(472, 1786636983, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(473, 1786636998, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 1167),
(474, 1786636998, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(475, 1786636998, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(476, 1786637000, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(477, 1786637009, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(478, 1786637015, 'slow_request', '[\"GET\",\"\\/guru\",\"App\\\\Http\\\\Controllers\\\\guruController@index\"]', 2215),
(479, 1786637015, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(480, 1786637015, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(481, 1786637018, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(482, 1786637035, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(483, 1786637039, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(484, 1786637041, 'slow_request', '[\"GET\",\"\\/guru\",\"App\\\\Http\\\\Controllers\\\\guruController@index\"]', 1474),
(485, 1786637041, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(486, 1786637041, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(487, 1786637043, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(488, 1786637047, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(489, 1786637049, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(490, 1786637338, 'slow_request', '[\"GET\",\"\\/absensi-harian\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@index\"]', 1813),
(491, 1786637338, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(492, 1786637338, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(493, 1786637340, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(494, 1786637342, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(495, 1786637343, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(496, 1786637349, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 1560),
(497, 1786637349, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(498, 1786637349, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(499, 1786637351, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(500, 1786637355, 'slow_request', '[\"DELETE\",\"\\/absensi-mapel\\/{absensi_mapel}\",\"App\\\\Http\\\\Controllers\\\\absensiController@destroy\"]', 1197),
(501, 1786637355, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(502, 1786637355, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(503, 1786637357, 'slow_request', '[\"POST\",\"\\/absensi\\/filter\",\"App\\\\Http\\\\Controllers\\\\absensiController@filter\"]', 1212),
(504, 1786637357, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(505, 1786637357, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(506, 1786637361, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 1252),
(507, 1786637361, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(508, 1786637361, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(509, 1786637363, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(510, 1786637370, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 1180),
(511, 1786637370, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(512, 1786637370, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(513, 1786637371, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(514, 1786637378, 'slow_request', '[\"GET\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@show\"]', 1205),
(515, 1786637378, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(516, 1786637378, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(517, 1786637393, 'slow_request', '[\"PUT\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@update\"]', 1213),
(518, 1786637393, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(519, 1786637393, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(520, 1786637395, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(521, 1786637397, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(522, 1786637419, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(523, 1786637424, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(524, 1786637451, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(525, 1786637457, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(526, 1786637473, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(527, 1786637482, 'slow_request', '[\"PUT\",\"\\/jadwal\\/{jadwal}\",\"App\\\\Http\\\\Controllers\\\\jadwalController@update\"]', 1215),
(528, 1786637482, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(529, 1786637482, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(530, 1786637484, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(531, 1786637486, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(532, 1786637493, 'slow_request', '[\"POST\",\"\\/absensi\\/validate\",\"App\\\\Http\\\\Controllers\\\\absenqrController@validateScan\"]', 1144),
(533, 1786637493, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(534, 1786637493, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(535, 1786637576, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 1596),
(536, 1786637576, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(537, 1786637576, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(538, 1786637578, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(539, 1786637748, 'slow_request', '[\"POST\",\"\\/absensi\\/validate\",\"App\\\\Http\\\\Controllers\\\\absenqrController@validateScan\"]', 1615),
(540, 1786637748, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(541, 1786637748, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(542, 1786637749, 'exception', '[\"ErrorException\",\"app\\\\Http\\\\Controllers\\\\absenqrController.php:221\"]', 1786637749),
(543, 1786638052, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(544, 1786638260, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(545, 1786638260, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(546, 1786638265, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(547, 1786638268, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(548, 1786638282, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(549, 1786638363, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(550, 1786638370, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(551, 1786638380, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(552, 1786638381, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(553, 1786638397, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(554, 1786638402, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(555, 1786638416, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 1660),
(556, 1786638416, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(557, 1786638416, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(558, 1786638421, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(559, 1786638565, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(560, 1786638570, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(561, 1786638588, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(562, 1786638591, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(563, 1786671472, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 1780),
(564, 1786671472, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(565, 1786671472, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(566, 1786671474, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 1258),
(567, 1786671474, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(568, 1786671474, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(569, 1786671483, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(570, 1786671484, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(571, 1786671489, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(572, 1786671520, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 1073),
(573, 1786671520, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(574, 1786671520, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(575, 1786671522, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(576, 1786671526, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(577, 1786671542, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(578, 1786671544, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(579, 1786671550, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(580, 1786671594, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(581, 1786671595, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(582, 1786672321, 'slow_request', '[\"GET\",\"\\/absensi-harian\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@index\"]', 38879),
(583, 1786672364, 'slow_request', '[\"GET\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@login\"]', 2280),
(584, 1786672545, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 4451),
(585, 1786672545, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(586, 1786672545, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(587, 1786672550, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 5959),
(588, 1786672550, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(589, 1786672550, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(590, 1786672563, 'slow_request', '[\"GET\",\"\\/absensi-mapel\",\"App\\\\Http\\\\Controllers\\\\absensiController@index\"]', 2886),
(591, 1786672563, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(592, 1786672563, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(593, 1786672567, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(594, 1786672569, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(595, 1786672571, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(596, 1786672576, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(597, 1786672577, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(598, 1786672581, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(599, 1786672582, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(600, 1786672590, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(601, 1786672591, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(602, 1786672593, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(603, 1786672595, 'slow_request', '[\"POST\",\"\\/absensi\\/filter\",\"App\\\\Http\\\\Controllers\\\\absensiController@filter\"]', 1023),
(604, 1786672595, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(605, 1786672595, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(606, 1786673991, 'slow_request', '[\"POST\",\"\\/absensi\\/filter\",\"App\\\\Http\\\\Controllers\\\\absensiController@filter\"]', 1067),
(607, 1786673991, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(608, 1786673991, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(609, 1786673995, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(610, 1786674014, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 1033),
(611, 1786674014, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(612, 1786674014, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(613, 1786674016, 'slow_request', '[\"GET\",\"\\/\",\"App\\\\Http\\\\Controllers\\\\IndexController@index\"]', 1006),
(614, 1786674016, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(615, 1786674016, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(616, 1786674167, 'slow_request', '[\"GET\",\"\\/qr-guru\\/{id}\\/download\",\"App\\\\Http\\\\Controllers\\\\QrGuruController@downloadQR\"]', 3582),
(617, 1786674167, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(618, 1786674167, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(619, 1786674198, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/validasi\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@validateScanGuru\"]', 1666),
(620, 1786674198, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(621, 1786674198, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(622, 1786674210, 'slow_request', '[\"POST\",\"\\/absensi-harian\\/datang\",\"App\\\\Http\\\\Controllers\\\\AbsensiHarianController@absenDatang\"]', 3771),
(623, 1786674210, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(624, 1786674210, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(625, 1786674215, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(626, 1786674255, 'slow_request', '[\"POST\",\"\\/login\",\"App\\\\Http\\\\Controllers\\\\AdminController@loginCheck\"]', 1361),
(627, 1786674255, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(628, 1786674255, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(629, 1786674257, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(630, 1786674259, 'slow_request', '[\"GET\",\"\\/jadwal\",\"App\\\\Http\\\\Controllers\\\\jadwalController@index\"]', 2965),
(631, 1786674259, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(632, 1786674259, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(633, 1786674263, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(634, 1786674273, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(635, 1786674273, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(636, 1786674280, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(637, 1786674297, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(638, 1786674299, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(639, 1786674300, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(640, 1786674304, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(641, 1786674305, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(642, 1786674322, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(643, 1786674323, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(644, 1786674333, 'slow_request', '[\"GET\",\"\\/ruangan\",\"App\\\\Http\\\\Controllers\\\\RuanganController@index\"]', 1401),
(645, 1786674333, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(646, 1786674333, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(647, 1786674338, 'slow_request', '[\"POST\",\"\\/ruangan\\/filter\",\"App\\\\Http\\\\Controllers\\\\RuanganController@filter\"]', 1232),
(648, 1786674338, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(649, 1786674338, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(650, 1786674342, 'slow_request', '[\"GET\",\"\\/qr-kelas\\/{id}\\/download\",\"App\\\\Http\\\\Controllers\\\\QrKelasController@downloadQR\"]', 2055),
(651, 1786674342, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(652, 1786674342, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(653, 1786674361, 'slow_request', '[\"GET\",\"\\/absen-qr\",\"App\\\\Http\\\\Controllers\\\\absenqrController@index\"]', 1358),
(654, 1786674361, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(655, 1786674361, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(656, 1786674367, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(657, 1786674402, 'slow_request', '[\"POST\",\"\\/absensi\\/scan\",\"App\\\\Http\\\\Controllers\\\\absenqrController@scanKelas\"]', 9422),
(658, 1786674402, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(659, 1786674402, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(660, 1786674413, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(661, 1786674414, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(662, 1786674427, 'slow_request', '[\"GET\",\"\\/rekap-absensi\\/guru\",\"App\\\\Http\\\\Controllers\\\\GajiController@dindex\"]', 1314),
(663, 1786674427, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(664, 1786674427, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(665, 1786674429, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(666, 1786674429, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(667, 1786674456, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(668, 1786674456, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(669, 1786674460, 'slow_request', '[\"GET\",\"\\/laporan-gaji\",\"App\\\\Http\\\\Controllers\\\\gajiansController@index\"]', 1068),
(670, 1786674460, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(671, 1786674460, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(672, 1786674462, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(673, 1786674472, 'slow_request', '[\"GET\",\"\\/gaji\\/slip-gaji\\/{guru_id}\\/slip\\/{bulan}\\/{tahun}\",\"App\\\\Http\\\\Controllers\\\\gajiansController@getDataGuru\"]', 1426),
(674, 1786674472, 'slow_user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(675, 1786674472, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(676, 1786674531, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(677, 1786674532, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(678, 1786674541, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(679, 1786674559, 'slow_request', '[\"GET\",\"\\/guru\",\"App\\\\Http\\\\Controllers\\\\guruController@index\"]', 1107),
(680, 1786674559, 'slow_user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(681, 1786674559, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(682, 1786674562, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(683, 1786674566, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(684, 1786674567, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(685, 1796800530, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(686, 1796800531, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(687, 1796800557, 'user_request', '9a05b6dc-472a-455c-93e0-cfe6146521eb', NULL),
(688, 1796800561, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(689, 1796800561, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL),
(690, 1796800736, 'user_request', '34af08e3-b8e3-481a-936e-6dfe46f6fa5d', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pulse_values`
--

CREATE TABLE `pulse_values` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `timestamp` int(10) UNSIGNED NOT NULL,
  `type` varchar(255) NOT NULL,
  `key` mediumtext NOT NULL,
  `key_hash` binary(16) GENERATED ALWAYS AS (unhex(md5(`key`))) VIRTUAL,
  `value` mediumtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `qr_guru`
--

CREATE TABLE `qr_guru` (
  `id` varchar(36) NOT NULL,
  `guru_id` varchar(36) NOT NULL,
  `token` varchar(100) NOT NULL,
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `file` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `qr_guru`
--

INSERT INTO `qr_guru` (`id`, `guru_id`, `token`, `aktif`, `file`, `created_at`, `updated_at`) VALUES
('5fece3af-404b-44fd-aecb-85bfb32d4df9', '59bdfbd6-f911-4118-b84c-a2a3dbc135b1', 'aa6aecde-16eb-480b-8f0d-91e3ef5ef2af', 1, 'uploads/qr/qrguru-admin.svg', '2025-10-04 08:07:41', '2025-10-04 08:07:41'),
('a4246d9e-2e40-4ab1-a8dd-71c02599677f', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', 'a75178f1-44b6-4e96-9db7-c41531691e6c', 1, 'uploads/qr/qrguru-Adriyani S.Pd.svg', '2026-06-14 08:57:42', '2026-06-14 08:57:42'),
('b528fc0c-56de-45cc-86bb-5485a019ad72', '58a4a9c8-6470-4eac-832a-21655edc049a', '95d2092d-595f-4efe-86f9-0768ef512f60', 1, 'uploads/qr/qrguru-pito.svg', '2025-11-02 07:45:18', '2025-11-02 07:45:18');

-- --------------------------------------------------------

--
-- Table structure for table `qr_kelas`
--

CREATE TABLE `qr_kelas` (
  `id` varchar(36) NOT NULL,
  `ruangan_id` varchar(36) NOT NULL,
  `token` varchar(100) NOT NULL,
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `file` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `qr_kelas`
--

INSERT INTO `qr_kelas` (`id`, `ruangan_id`, `token`, `aktif`, `file`, `created_at`, `updated_at`) VALUES
('5496a375-41ef-4afc-955a-b31f64f908ac', '0cb18345-eadc-4559-8c70-fc436ca3200b', 'e97408d6-a919-459d-8f0e-467f9c5f3a6c', 1, 'uploads/qr/qrruangan-fhf.svg', '2025-10-01 08:58:21', '2025-10-01 08:58:21'),
('59dbcc0f-d7c6-4832-a61c-fb282ce01074', 'd4efd910-0c23-4263-82a4-09b43d66f831', '52daeda9-9ddf-4715-a14c-93598f6094ba', 1, 'uploads/qr/qrkelas-d4efd910-0c23-4263-82a4-09b43d66f831.svg', '2025-09-04 07:53:52', '2025-09-04 07:53:52'),
('9f4bfdee-1cc3-4d02-beb5-be8659f3d975', '01c35dde-8f21-442f-90f7-fe4a341daae3', 'af0f7169-7cd1-4371-ac08-9cee7f8e2bcd', 1, 'uploads/qr/qrkelas-01c35dde-8f21-442f-90f7-fe4a341daae3.svg', '2025-09-04 07:59:58', '2025-09-04 07:59:58'),
('ff7d77e1-2276-4a02-823f-31c60f2beee2', 'dd8387c4-6e43-45e6-be23-3d0ba0896528', 'bf2e8bf6-ccbe-40b5-a526-d1fc9ac18fc7', 1, 'uploads/qr/qrkelas-dd8387c4-6e43-45e6-be23-3d0ba0896528.svg', '2025-09-14 02:55:03', '2025-09-14 02:55:03');

-- --------------------------------------------------------

--
-- Table structure for table `ruangans`
--

CREATE TABLE `ruangans` (
  `id` varchar(36) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ruangans`
--

INSERT INTO `ruangans` (`id`, `nama`, `created_at`, `updated_at`) VALUES
('01c35dde-8f21-442f-90f7-fe4a341daae3', 'x tkj 1', '2025-09-04 07:59:50', '2025-09-04 07:59:50'),
('0cb18345-eadc-4559-8c70-fc436ca3200b', 'fhf', '2025-10-01 08:58:14', '2025-10-01 08:58:14'),
('a6c4c943-ebc1-4098-a0bb-c4d715310d84', 'dsd', '2026-06-30 05:58:50', '2026-06-30 05:58:50'),
('d4efd910-0c23-4263-82a4-09b43d66f831', 'lab tkj', '2025-09-04 07:42:29', '2025-09-04 07:42:29');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(36) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` varchar(36) NOT NULL,
  `key` varchar(255) NOT NULL,
  `value` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `key`, `value`, `created_at`, `updated_at`) VALUES
('19c5327c-c293-4d21-bfc9-8ec1abdd7ace', 'minggu', '4', '2025-10-19 08:18:56', '2025-10-19 08:29:06'),
('1cace661-089b-42bd-99c4-e1005959c742', 'jp', '40', '2025-11-03 09:36:16', '2025-11-03 09:36:16'),
('8cbcd705-a082-4504-98ec-8476b6200180', 'gaji_mengajar', '12500', '2025-10-08 05:57:22', '2025-10-22 15:36:09'),
('9670b5f5-7202-11f1-b6b9-0a0027000028', 'alamat_ip', '192.168', '2026-06-27 08:32:02', '2026-07-12 13:39:50'),
('a174d617-0c8d-4b9d-a7fe-9c65b52ed594', 'logo', 'uploads/1760862676_68f4a1d4a1119.webp', '2025-09-09 09:04:15', '2025-10-19 08:31:16'),
('b09c7446-9035-4ab4-b873-68114129bd50', 'nama', 'SIMAKA', '2025-09-09 08:57:45', '2025-10-19 08:30:55'),
('e138d7db-9010-4060-ad4d-7ef82095be0b', 'kop_surat', 'uploads/1757412080_68bffaf0075be.webp', '2025-09-09 09:05:58', '2025-09-09 10:01:20');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` varchar(36) NOT NULL,
  `guru_id` varchar(36) NOT NULL,
  `jabatan_id` varchar(36) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `guru_id`, `jabatan_id`, `email`, `password`, `status`, `email_verified_at`, `remember_token`, `created_at`, `updated_at`) VALUES
('34af08e3-b8e3-481a-936e-6dfe46f6fa5d', '59bdfbd6-f911-4118-b84c-a2a3dbc135b1', '2b344078-2a25-4ee8-b539-763391512335', 'admin@gmail.com', '$2y$12$BZhT90MvYZlFn638YV4leuazupCjcwTMeBaNVeGATE.MTdbMEcZ..', 1, NULL, NULL, '2025-09-14 03:30:03', '2025-09-14 03:30:03'),
('56b7df91-07f6-4288-aea3-4834d8967823', 'a0173faf-74ee-4083-8198-e97dcfe7fe61', 'de25a748-ce98-4e41-9aad-d6fb83552a00', 'bend@gmail.com', '$2y$12$H8AC7KcivTEW6V/vc42IwOZjv86R4xlqqWteR2WHIc1Hd5oo2BsDi', 1, NULL, NULL, '2025-09-12 14:29:34', '2025-09-15 14:13:11'),
('9a05b6dc-472a-455c-93e0-cfe6146521eb', '6d9f1e2f-9db9-45b7-94e4-a588cdafaad7', 'acbb21cd-2ec6-4a27-ab4f-fa952c4140a5', 'guru1@gmail.com', '$2y$12$ArR7W5OynUZQRxbbeRVtsukw3hokavvrd0mPk2IjN..BthBqeK8EW', 1, NULL, NULL, '2025-09-12 15:06:12', '2025-09-15 14:12:30'),
('d81c0f1c-67da-4837-8906-fb19edeb8c02', '617049cb-0c66-4530-8f05-733ed168a37c', 'acbb21cd-2ec6-4a27-ab4f-fa952c4140a5', 'guru2@gmail.com', '$2y$12$etKo5tUZFSQF34nk8lez0O2JhYhIAECZcf6srfuix24FuDd2njrTK', 1, NULL, NULL, '2026-06-30 05:59:39', '2026-06-30 05:59:39');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `absensis`
--
ALTER TABLE `absensis`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `absensi_harians`
--
ALTER TABLE `absensi_harians`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `absensi_harians_guru_id_tanggal_unique` (`guru_id`,`tanggal`);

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
-- Indexes for table `gurus`
--
ALTER TABLE `gurus`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `gurus_nik_unique` (`nik`);

--
-- Indexes for table `hari_liburs`
--
ALTER TABLE `hari_liburs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kalender_unique` (`nama`,`tanggal_mulai`,`tanggal_selesai`),
  ADD KEY `hari_liburs_tanggal_mulai_index` (`tanggal_mulai`),
  ADD KEY `hari_liburs_tanggal_selesai_index` (`tanggal_selesai`),
  ADD KEY `hari_liburs_aktif_index` (`aktif`),
  ADD KEY `hari_liburs_jenis_index` (`jenis`),
  ADD KEY `hari_liburs_sumber_index` (`sumber`);

--
-- Indexes for table `jabatans`
--
ALTER TABLE `jabatans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jadwals`
--
ALTER TABLE `jadwals`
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
-- Indexes for table `jurusans`
--
ALTER TABLE `jurusans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kelass`
--
ALTER TABLE `kelass`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mata_pelajarans`
--
ALTER TABLE `mata_pelajarans`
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
-- Indexes for table `potongans`
--
ALTER TABLE `potongans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pulse_aggregates`
--
ALTER TABLE `pulse_aggregates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pulse_aggregates_bucket_period_type_aggregate_key_hash_unique` (`bucket`,`period`,`type`,`aggregate`,`key_hash`),
  ADD KEY `pulse_aggregates_period_bucket_index` (`period`,`bucket`),
  ADD KEY `pulse_aggregates_type_index` (`type`),
  ADD KEY `pulse_aggregates_period_type_aggregate_bucket_index` (`period`,`type`,`aggregate`,`bucket`);

--
-- Indexes for table `pulse_entries`
--
ALTER TABLE `pulse_entries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pulse_entries_timestamp_index` (`timestamp`),
  ADD KEY `pulse_entries_type_index` (`type`),
  ADD KEY `pulse_entries_key_hash_index` (`key_hash`),
  ADD KEY `pulse_entries_timestamp_type_key_hash_value_index` (`timestamp`,`type`,`key_hash`,`value`);

--
-- Indexes for table `pulse_values`
--
ALTER TABLE `pulse_values`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pulse_values_type_key_hash_unique` (`type`,`key_hash`),
  ADD KEY `pulse_values_timestamp_index` (`timestamp`),
  ADD KEY `pulse_values_type_index` (`type`);

--
-- Indexes for table `qr_guru`
--
ALTER TABLE `qr_guru`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `qr_guru_token_unique` (`token`);

--
-- Indexes for table `qr_kelas`
--
ALTER TABLE `qr_kelas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `qr_kelas_token_unique` (`token`);

--
-- Indexes for table `ruangans`
--
ALTER TABLE `ruangans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `settings_key_unique` (`key`);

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
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=98;

--
-- AUTO_INCREMENT for table `pulse_aggregates`
--
ALTER TABLE `pulse_aggregates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2477;

--
-- AUTO_INCREMENT for table `pulse_entries`
--
ALTER TABLE `pulse_entries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=691;

--
-- AUTO_INCREMENT for table `pulse_values`
--
ALTER TABLE `pulse_values`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
