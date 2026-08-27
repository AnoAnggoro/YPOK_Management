-- ========================================
-- YPOK MANAGEMENT SYSTEM - COMPLETE DATABASE
-- ========================================
-- Database: ypok_management
-- Created: 2025
-- ========================================

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

--
-- Database: `ypok_management`
--

-- --------------------------------------------------------

--
-- Drop existing tables if exists (untuk clean install)
--

DROP TABLE IF EXISTS `sertifikasi_kohai`;
DROP TABLE IF EXISTS `prestasi_kohai`;
DROP TABLE IF EXISTS `kohai`;
DROP TABLE IF EXISTS `sertifikasi_msh`;
DROP TABLE IF EXISTS `prestasi_msh`;
DROP TABLE IF EXISTS `master_sabuk_hitam`;
DROP TABLE IF EXISTS `users`;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `role` enum('admin','user') DEFAULT 'user',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `users` (default admin account)
-- Username: admin
-- Akun dibuat lewat: php database/create_admin.php <username> <password>
--

INSERT INTO `users` (`id`, `username`, `password`, `nama_lengkap`, `email`, `role`) VALUES
(1, 'admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Administrator', 'admin@ypok.com', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `master_sabuk_hitam` (MSH)
--

CREATE TABLE `master_sabuk_hitam` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nomor_sertifikat` varchar(50) DEFAULT NULL,
  `nama` varchar(255) NOT NULL,
  `tempat_lahir` varchar(100) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `jenis_kelamin` enum('L','P') DEFAULT 'L',
  `tingkat_sabuk` varchar(50) DEFAULT NULL,
  `tanggal_lulus` date DEFAULT NULL,
  `nomor_ijazah` varchar(100) DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `no_telp` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'aktif',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nomor_sertifikat` (`nomor_sertifikat`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `prestasi_msh`
--

CREATE TABLE `prestasi_msh` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `msh_id` int(11) NOT NULL,
  `nama_prestasi` varchar(255) NOT NULL,
  `tanggal_prestasi` date DEFAULT NULL,
  `keterangan` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `msh_id` (`msh_id`),
  CONSTRAINT `prestasi_msh_ibfk_1` FOREIGN KEY (`msh_id`) REFERENCES `master_sabuk_hitam` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `sertifikasi_msh`
--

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
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `msh_id` (`msh_id`),
  CONSTRAINT `sertifikasi_msh_ibfk_1` FOREIGN KEY (`msh_id`) REFERENCES `master_sabuk_hitam` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `kohai`
--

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
  `status` varchar(20) DEFAULT 'Aktif',
  `alamat` text DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_kohai` (`kode_kohai`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `prestasi_kohai`
--

CREATE TABLE `prestasi_kohai` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kohai_id` int(11) NOT NULL,
  `nama_prestasi` varchar(255) NOT NULL,
  `tanggal_prestasi` date DEFAULT NULL,
  `keterangan` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `kohai_id` (`kohai_id`),
  CONSTRAINT `prestasi_kohai_ibfk_1` FOREIGN KEY (`kohai_id`) REFERENCES `kohai` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `sertifikasi_kohai`
--

CREATE TABLE `sertifikasi_kohai` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kohai_id` int(11) NOT NULL,
  `nama_sertifikasi` varchar(255) DEFAULT NULL,
  `nomor_sertifikat` varchar(100) DEFAULT NULL,
  `penerbit` varchar(100) DEFAULT NULL,
  `tanggal_terbit` date DEFAULT NULL,
  `tanggal_kadaluarsa` date DEFAULT NULL,
  `status` enum('valid','expired','permanent') DEFAULT 'valid',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `kohai_id` (`kohai_id`),
  CONSTRAINT `sertifikasi_kohai_ibfk_1` FOREIGN KEY (`kohai_id`) REFERENCES `kohai` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Auto Increment values
--

ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

ALTER TABLE `master_sabuk_hitam`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `prestasi_msh`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `sertifikasi_msh`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `kohai`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `prestasi_kohai`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `sertifikasi_kohai`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

COMMIT;

-- ========================================
-- END OF DATABASE STRUCTURE
-- ========================================
--
-- Cara Import:
-- 1. Buka phpMyAdmin
-- 2. Buat database baru dengan nama: ypok_management
-- 3. Pilih database ypok_management
-- 4. Klik tab "Import"
-- 5. Pilih file SQL ini
-- 6. Klik "Go" untuk import
--
-- Default Login:
-- Username: admin
-- Akun dibuat lewat: php database/create_admin.php <username> <password>
--
-- ========================================
