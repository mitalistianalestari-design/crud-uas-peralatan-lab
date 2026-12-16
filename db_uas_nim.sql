-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.30 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.1.0.6537
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for db_uts_251011700870
CREATE DATABASE IF NOT EXISTS `db_uts_251011700870` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `db_uts_251011700870`;

-- Dumping structure for table db_uts_251011700870.cache
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_uts_251011700870.cache: ~0 rows (approximately)

-- Dumping structure for table db_uts_251011700870.cache_locks
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_uts_251011700870.cache_locks: ~0 rows (approximately)

-- Dumping structure for table db_uts_251011700870.failed_jobs
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_uts_251011700870.failed_jobs: ~0 rows (approximately)

-- Dumping structure for table db_uts_251011700870.jobs
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_uts_251011700870.jobs: ~0 rows (approximately)

-- Dumping structure for table db_uts_251011700870.job_batches
CREATE TABLE IF NOT EXISTS `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_uts_251011700870.job_batches: ~0 rows (approximately)

-- Dumping structure for table db_uts_251011700870.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_uts_251011700870.migrations: ~4 rows (approximately)
INSERT IGNORE INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '0001_01_01_000000_create_users_table', 1),
	(2, '0001_01_01_000001_create_cache_table', 1),
	(3, '0001_01_01_000002_create_jobs_table', 1),
	(4, '2026_10_22_141230_create_songs_table', 2),
	(5, '2026_10_23_074438_add_youtube_video_id_to_songs_table', 3),
	(6, '2026_12_11_032721_add_role_to_users_table', 4);

-- Dumping structure for table db_uts_251011700870.password_reset_tokens
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_uts_251011700870.password_reset_tokens: ~0 rows (approximately)

-- Dumping structure for table db_uts_251011700870.sessions
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_uts_251011700870.sessions: ~3 rows (approximately)
INSERT IGNORE INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
	('aDYYSpBQXK4u8rRkJ3ij8yNRDhAXAxFnm1opIFtr', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJ4V2x4c25QTXhuREt2allaSHlQbXZzYTNNeEl3anU0Mk9KdW9TZWNSIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9hZG1pblwvc29uZ3MiLCJyb3V0ZSI6ImFkbWluLnNvbmdzLmluZGV4In0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfSwiYWRtaW5faWQiOjF9', 1796973730),
	('f6WVTtp9PCSVyIDiH0XrN8cyA0wyBir3GFG4KHaU', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJwY01yOTBOWDNBelhGSFozR1VEcDBLTWp6U2hKYzBkQU9CbXQwa1FaIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9hcnRpcyIsInJvdXRlIjoic29uZ3MuaW5kZXgifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1792811535),
	('JZ3uTcrQG041Ji4k9TgJxuuP03HSo0IS3C9BLO1K', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJ5V1BVcUFSek1LUTB3bU9ydFJSODJDWDdSdDY0WW5ieWxLbVliWTJ6IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9sb2dpbiIsInJvdXRlIjoibG9naW4ifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1796972951);

-- Dumping structure for table db_uts_251011700870.songs
CREATE TABLE IF NOT EXISTS `songs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `artist` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `album` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `genre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `duration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `release_year` year NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `youtube_video_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=105 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_uts_251011700870.songs: ~101 rows (approximately)
INSERT IGNORE INTO `songs` (`id`, `title`, `artist`, `album`, `genre`, `duration`, `image`, `release_year`, `created_at`, `updated_at`, `youtube_video_id`) VALUES
	(2, 'Evaluasi', 'Hindia', 'Menari dengan Bayangan', 'Indie Pop', '3:52', 'evaluasi.jpg', '2019', '2026-10-22 07:30:07', '2026-10-22 07:30:07', 'cWrSjCZ5AeE'),
	(3, 'Zona Nyaman', 'Fourtwnty', 'Lelaku', 'Folk', '4:25', 'zona-nyaman.jpg', '2015', '2026-10-22 07:30:07', '2026-10-22 07:30:07', NULL),
	(5, 'Rumah ke Rumah', 'Hindia', 'Menari dengan Bayangan', 'Indie Pop', '4:49', 'rumah-ke-rumah.jpg', '2019', '2026-10-22 07:30:07', '2026-10-22 07:30:07', NULL),
	(6, 'Secukupnya', 'Hindia', 'Menari dengan Bayangan', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(7, 'Evakuasi', 'Hindia', 'Menari dengan Bayangan', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(8, 'Besok Mungkin Kita Sampai', 'Hindia', 'Menari dengan Bayangan', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(9, 'Belum Tidur', 'Hindia', 'Menari dengan Bayangan', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(10, 'Mata Air', 'Hindia', 'Menari dengan Bayangan', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(11, 'Wejangan Mama', 'Hindia', 'Menari dengan Bayangan', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(12, 'Untuk Apa / Untuk Apa?', 'Hindia', 'Menari dengan Bayangan', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(13, 'Dehidrasi', 'Hindia', 'Menari dengan Bayangan', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(14, 'Cincin', 'Hindia', 'Lagipula Hidup Akan Berakhir', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(15, 'Janji Palsu', 'Hindia', 'Lagipula Hidup Akan Berakhir', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(16, 'Matahari Tenggelam', 'Hindia', 'Lagipula Hidup Akan Berakhir', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(17, 'Satu Hari Lagi', 'Hindia', 'Lagipula Hidup Akan Berakhir', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(18, 'Perkara Tubuh', 'Hindia', 'Lagipula Hidup Akan Berakhir', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(19, 'Nabi Palsu', 'Hindia', 'Lagipula Hidup Akan Berakhir', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(20, 'Wawancara Liar', 'Hindia', 'Lagipula Hidup Akan Berakhir', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(21, 'Masalah Masa Depan', 'Hindia', 'Lagipula Hidup Akan Berakhir', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(22, 'Berdansalah, Karir Ini Tak Ada Artinya', 'Hindia', 'Lagipula Hidup Akan Berakhir', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(23, 'Ibel', 'Hindia', 'Lagipula Hidup Akan Berakhir', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(24, 'Tujuh Belas', 'Tulus', 'Manusia', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(25, 'Kelana', 'Tulus', 'Manusia', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(26, 'Remedi', 'Tulus', 'Manusia', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(27, 'Interaksi', 'Tulus', 'Manusia', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(28, 'Ingkar', 'Tulus', 'Manusia', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(29, 'Jatuh Suka', 'Tulus', 'Manusia', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(30, 'Nala', 'Tulus', 'Manusia', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(31, 'Hati-Hati di Jalan', 'Tulus', 'Manusia', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(32, 'Diri', 'Tulus', 'Manusia', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(33, 'Satu Kali', 'Tulus', 'Manusia', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(34, 'Sahabat Sejati', 'Sheila On 7', 'Kisah Klasik untuk Masa Depan', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(35, 'Bila Kau Tak Disampingku', 'Sheila On 7', 'Kisah Klasik untuk Masa Depan', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(36, 'Sephia', 'Sheila On 7', 'Kisah Klasik untuk Masa Depan', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(37, 'Sebuah Kisah Klasik', 'Sheila On 7', 'Kisah Klasik untuk Masa Depan', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(38, 'Just For My Mom', 'Sheila On 7', 'Kisah Klasik untuk Masa Depan', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(39, 'Pagi Yang Menakjubkan', 'Sheila On 7', 'Kisah Klasik untuk Masa Depan', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(40, 'Lihat, Dengar, Rasakan', 'Sheila On 7', 'Kisah Klasik untuk Masa Depan', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(41, 'Tunggu Aku di Jakarta', 'Sheila On 7', 'Kisah Klasik untuk Masa Depan', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(42, 'Terlintas 2 Kata', 'Sheila On 7', 'Kisah Klasik untuk Masa Depan', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(43, 'Kisah Klasik untuk Masa Depan', 'Sheila On 7', 'Kisah Klasik untuk Masa Depan', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(44, 'Tunjukkan Padaku', 'Sheila On 7', '07 Des', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(45, 'Hingga Ujung Waktu', 'Sheila On 7', '07 Des', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(46, 'Seberapa Pantas', 'Sheila On 7', '07 Des', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(47, 'Seandainya', 'Sheila On 7', '07 Des', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(48, 'Buat Aku Tersenyum', 'Sheila On 7', '07 Des', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(49, 'Mari Bercinta', 'Sheila On 7', '07 Des', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(50, 'Jalan Terus', 'Sheila On 7', '07 Des', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(52, 'Pria Kesepian', 'Sheila On 7', '07 Des', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(53, 'Nyala', 'Sal Priadi', 'Berhati', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(54, '1-2-CHA-CHA', 'Sal Priadi', 'Berhati', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(55, 'Malam Malam Ubud', 'Sal Priadi', 'Berhati', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(56, 'Di Timur', 'Sal Priadi', 'Berhati', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(57, 'Melebur Semesta', 'Sal Priadi', 'Berhati', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(58, 'Kultusan', 'Sal Priadi', 'Berhati', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(59, 'Ikat Aku di Tulang Belikatmu', 'Sal Priadi', 'Berhati', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(60, 'Amin Paling Serius', 'Sal Priadi', 'Berhati', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(61, 'Dalam Diam', 'Sal Priadi', 'Berhati', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(62, 'Jelita', 'Sal Priadi', 'Berhati', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(63, 'Aku Tenang', 'Fourtwnty', 'Lelaku', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(64, 'Hitam Putih', 'Fourtwnty', 'Lelaku', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(65, 'Fana Merah Jambu', 'Fourtwnty', 'Lelaku', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(66, 'Puisi Alam', 'Fourtwnty', 'Lelaku', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(67, 'Argumentasi Dimensi', 'Fourtwnty', 'Lelaku', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(68, 'Diskusi Senja', 'Fourtwnty', 'Lelaku', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(69, 'Iritasi Ringan', 'Fourtwnty', 'Lelaku', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(70, 'Trilogi', 'Fourtwnty', 'Lelaku', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(71, 'Realita', 'Fourtwnty', 'Lelaku', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(72, 'Angin Pujaan Hujan', 'Payung Teduh', 'Payung Teduh', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(73, 'Resah', 'Payung Teduh', 'Payung Teduh', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(74, 'Berdua Saja', 'Payung Teduh', 'Payung Teduh', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(75, 'Untuk Perempuan yang Sedang dalam Pelukan', 'Payung Teduh', 'Payung Teduh', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(76, 'Kucari Kamu', 'Payung Teduh', 'Payung Teduh', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(77, 'Tidurlah', 'Payung Teduh', 'Payung Teduh', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(78, 'Amy', 'Payung Teduh', 'Payung Teduh', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(79, 'Rahasia', 'Payung Teduh', 'Payung Teduh', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(80, 'Cerita Tentang Gunung dan Laut', 'Payung Teduh', 'Payung Teduh', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(81, 'Menuju Senja', 'Payung Teduh', 'Payung Teduh', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(82, 'Kita Usahakan Rumah Itu', 'Sal Priadi', 'MARKERS AND SUCH PENS FLASHDISKS', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(83, 'Gala Bunga Matahari', 'Sal Priadi', 'MARKERS AND SUCH PENS FLASHDISKS', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(84, 'Mesra-mesraannya Kecil-kecilan Dulu', 'Sal Priadi', 'MARKERS AND SUCH PENS FLASHDISKS', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(85, 'Foto Kita Blur', 'Sal Priadi', 'MARKERS AND SUCH PENS FLASHDISKS', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(86, 'Besok Kita Pergi Makan', 'Sal Priadi', 'MARKERS AND SUCH PENS FLASHDISKS', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(87, 'Ada Titik-titik di Ujung Doa', 'Sal Priadi', 'MARKERS AND SUCH PENS FLASHDISKS', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(88, 'Mencintaimu', 'Sal Priadi', 'MARKERS AND SUCH PENS FLASHDISKS', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(89, 'I\'d Like to Watch You Sleeping', 'Sal Priadi', 'MARKERS AND SUCH PENS FLASHDISKS', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(90, 'Serta Mulia', 'Sal Priadi', 'MARKERS AND SUCH PENS FLASHDISKS', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(91, 'Kita Usahakan Rumah Itu (Reprise)', 'Sal Priadi', 'MARKERS AND SUCH PENS FLASHDISKS', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(92, 'Penjaga Hati', 'Nadhif Basalamah', 'Nadhif', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(93, 'Bergema Sampai Selamanya', 'Nadhif Basalamah', 'Nadhif', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(94, 'Kota Ini Tak Sama Tanpamu', 'Nadhif Basalamah', 'Nadhif', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(95, 'Jatuh Cinta Lagi', 'Nadhif Basalamah', 'Nadhif', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(96, 'Ceritaku Ceritamu', 'Nadhif Basalamah', 'Nadhif', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(97, 'Semusim', 'Nadhif Basalamah', 'Nadhif', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(98, 'Masih Ada Waktunya', 'Nadhif Basalamah', 'Nadhif', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(99, 'Bukan Kendalimu', 'Nadhif Basalamah', 'Nadhif', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(100, 'BSS & KITST', 'Nadhif Basalamah', 'Nadhif', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(101, 'Kota Ini Tak Sama Tanpamu (Acoustic)', 'Nadhif Basalamah', 'Nadhif', 'Pop', '0:00', 'default.jpg', '2020', '2026-10-23 03:26:24', '2026-10-23 03:26:24', NULL),
	(102, 'Tentang Hidup', 'Sheila On 7', '07 Des', 'Pop', '4:30', 'default.jpg', '2002', '2026-10-23 03:29:54', '2026-10-23 03:29:54', NULL),
	(103, 'Saat Aku Lanjut Usia', 'Sheila On 7', '07 Des', 'Pop', '3:10', 'default.jpg', '2002', '2026-10-23 03:32:29', '2026-10-23 03:32:29', NULL);

-- Dumping structure for table db_uts_251011700870.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_uts_251011700870.users: ~0 rows (approximately)
INSERT IGNORE INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
	(1, 'Admin MusikLokal', 'admin@musiklokal.com', NULL, '$2y$12$1elJH4hZBX1ZFzni2PHkEuXscz8Ee8BqOWkaL2e7OeKvOkCDnYXkG', 'admin', NULL, '2026-12-10 20:37:13', '2026-12-11 00:12:01');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
