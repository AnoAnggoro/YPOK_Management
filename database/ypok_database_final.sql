-- ========================================
-- YPOK MANAGEMENT SYSTEM - FINAL DATABASE
-- Sesuai dengan struktur kode PHP MSH & KOHAI
-- ========================================

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ypok_management`
--
CREATE DATABASE IF NOT EXISTS `ypok_management` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `ypok_management`;

-- --------------------------------------------------------
-- DROP EXISTING TABLES
-- --------------------------------------------------------

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS `sertifikasi_kohai`;
DROP TABLE IF EXISTS `prestasi_kohai`;
DROP TABLE IF EXISTS `kohai`;
DROP TABLE IF EXISTS `sertifikasi_msh`;
DROP TABLE IF EXISTS `prestasi_msh`;
DROP TABLE IF EXISTS `master_sabuk_hitam`;
DROP TABLE IF EXISTS `users`;

SET FOREIGN_KEY_CHECKS = 1;

-- --------------------------------------------------------
-- TABLE: users
-- --------------------------------------------------------

CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `role` enum('admin','user') DEFAULT 'user',
  `foto_profil` varchar(255) DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `last_login` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `users` (`id`, `username`, `password`, `nama_lengkap`, `email`, `role`, `status`) VALUES
(1, 'admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Administrator YPOK', 'admin@ypok.com', 'admin', 'active');

-- --------------------------------------------------------
-- TABLE: master_sabuk_hitam (MSH)
-- Sesuai dengan kode PHP msh.php
-- --------------------------------------------------------

CREATE TABLE `master_sabuk_hitam` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `no_msh` varchar(50) DEFAULT NULL COMMENT 'No. MSH dari form nomor_msh',
  `nama` varchar(255) NOT NULL,
  `tempat_lahir` varchar(100) DEFAULT NULL,
  `jenis_kelamin` enum('L','P') DEFAULT 'L',
  `tingkat_dan` varchar(50) DEFAULT NULL COMMENT 'Dan 1-9 dari form tingkat_dan',
  `tanggal_lahir` date DEFAULT NULL COMMENT 'Dari form tanggal_lahir (temporary)',
  `nomor_ijazah` varchar(100) DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `no_telp` varchar(20) DEFAULT NULL,
  `dojo_cabang` varchar(100) DEFAULT NULL COMMENT 'Digunakan untuk dojo_cabang (temporary)',
  `status` enum('aktif','non-aktif','meninggal') DEFAULT 'aktif',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_nama` (`nama`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- TABLE: prestasi_msh
-- --------------------------------------------------------

CREATE TABLE `prestasi_msh` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `msh_id` int(11) NOT NULL,
  `nama_prestasi` varchar(255) NOT NULL,
  `tanggal_prestasi` date DEFAULT NULL,
  `keterangan` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `msh_id` (`msh_id`),
  CONSTRAINT `prestasi_msh_ibfk_1` FOREIGN KEY (`msh_id`) REFERENCES `master_sabuk_hitam` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- TABLE: sertifikasi_msh
-- --------------------------------------------------------

CREATE TABLE `sertifikasi_msh` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `msh_id` int(11) NOT NULL,
  `nama_sertifikasi` varchar(255) DEFAULT NULL,
  `nomor_sertifikat` varchar(100) DEFAULT NULL,
  `penerbit` varchar(100) DEFAULT NULL,
  `level` varchar(50) DEFAULT NULL,
  `tanggal_terbit` date DEFAULT NULL,
  `tanggal_kadaluarsa` date DEFAULT NULL,
  `status` enum('valid','expired','permanent') DEFAULT 'valid',
  `file_sertifikat` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `msh_id` (`msh_id`),
  KEY `idx_status` (`status`),
  CONSTRAINT `sertifikasi_msh_ibfk_1` FOREIGN KEY (`msh_id`) REFERENCES `master_sabuk_hitam` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- TABLE: kohai
-- --------------------------------------------------------

CREATE TABLE `kohai` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kode_kohai` varchar(50) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `tempat_lahir` varchar(100) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `jenis_kelamin` enum('L','P') DEFAULT 'L',
  `tingkat_kyu` varchar(50) DEFAULT NULL,
  `sabuk` varchar(50) DEFAULT NULL,
  `dojo_cabang` varchar(100) DEFAULT NULL,
  `no_telp` varchar(20) DEFAULT NULL,
  `status` enum('Aktif','Non-Aktif','Meninggal') DEFAULT 'Aktif',
  `alamat` text DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `nama_wali` varchar(255) DEFAULT NULL,
  `no_telp_wali` varchar(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_kohai` (`kode_kohai`),
  KEY `idx_nama` (`nama`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- TABLE: prestasi_kohai
-- --------------------------------------------------------

CREATE TABLE `prestasi_kohai` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kohai_id` int(11) NOT NULL,
  `nama_prestasi` varchar(255) NOT NULL,
  `tanggal_prestasi` date DEFAULT NULL,
  `keterangan` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `kohai_id` (`kohai_id`),
  CONSTRAINT `prestasi_kohai_ibfk_1` FOREIGN KEY (`kohai_id`) REFERENCES `kohai` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- TABLE: sertifikasi_kohai
-- --------------------------------------------------------

CREATE TABLE `sertifikasi_kohai` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kohai_id` int(11) NOT NULL,
  `nama_sertifikasi` varchar(255) DEFAULT NULL,
  `nomor_sertifikat` varchar(100) DEFAULT NULL,
  `penerbit` varchar(100) DEFAULT NULL,
  `tanggal_terbit` date DEFAULT NULL,
  `tanggal_kadaluarsa` date DEFAULT NULL,
  `status` enum('valid','expired','permanent') DEFAULT 'valid',
  `file_sertifikat` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `kohai_id` (`kohai_id`),
  KEY `idx_status` (`status`),
  CONSTRAINT `sertifikasi_kohai_ibfk_1` FOREIGN KEY (`kohai_id`) REFERENCES `kohai` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- AUTO INCREMENT
-- --------------------------------------------------------

ALTER TABLE `users` MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
ALTER TABLE `master_sabuk_hitam` MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
ALTER TABLE `prestasi_msh` MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
ALTER TABLE `sertifikasi_msh` MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
ALTER TABLE `kohai` MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
ALTER TABLE `prestasi_kohai` MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
ALTER TABLE `sertifikasi_kohai` MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

-- ========================================
-- INSTALASI SELESAI
-- Akun dibuat lewat: php database/create_admin.php <username> <password>
-- ========================================
