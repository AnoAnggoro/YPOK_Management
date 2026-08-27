-- ========================================
-- YPOK MANAGEMENT SYSTEM - FINAL DATABASE
-- ========================================
-- Database: ypok_management
-- Version: 1.0
-- Created: 2025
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
-- DROP EXISTING TABLES (untuk clean install)
-- --------------------------------------------------------

DROP TABLE IF EXISTS `sertifikasi_kohai`;
DROP TABLE IF EXISTS `prestasi_kohai`;
DROP TABLE IF EXISTS `kohai`;
DROP TABLE IF EXISTS `sertifikasi_msh`;
DROP TABLE IF EXISTS `prestasi_msh`;
DROP TABLE IF EXISTS `master_sabuk_hitam`;
DROP TABLE IF EXISTS `users`;

-- --------------------------------------------------------
-- TABLE: users
-- Untuk autentikasi dan manajemen user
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
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
-- Default Admin Account
-- Username: admin
-- Akun dibuat lewat: php database/create_admin.php <username> <password>
--

INSERT INTO `users` (`id`, `username`, `password`, `nama_lengkap`, `email`, `role`, `status`) VALUES
(1, 'admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Administrator YPOK', 'admin@ypok.com', 'admin', 'active');

-- --------------------------------------------------------
-- TABLE: master_sabuk_hitam (MSH)
-- Untuk data Master Sabuk Hitam (Dan 1-9)
-- --------------------------------------------------------

CREATE TABLE `master_sabuk_hitam` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nomor_sertifikat` varchar(50) DEFAULT NULL,
  `nama` varchar(255) NOT NULL,
  `tempat_lahir` varchar(100) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `jenis_kelamin` enum('L','P') DEFAULT 'L',
  `tingkat_sabuk` varchar(50) DEFAULT NULL COMMENT 'Dan 1 sampai Dan 9',
  `tanggal_lulus` date DEFAULT NULL COMMENT 'Tanggal kelulusan ujian',
  `nomor_ijazah` varchar(100) DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `no_telp` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL COMMENT 'Digunakan untuk menyimpan dojo/cabang',
  `status` enum('aktif','non-aktif','meninggal') DEFAULT 'aktif',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nomor_sertifikat` (`nomor_sertifikat`),
  KEY `idx_nama` (`nama`),
  KEY `idx_tingkat_sabuk` (`tingkat_sabuk`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- TABLE: prestasi_msh
-- Untuk menyimpan prestasi Master Sabuk Hitam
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
-- Untuk menyimpan sertifikasi resmi MSH
-- --------------------------------------------------------

CREATE TABLE `sertifikasi_msh` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `msh_id` int(11) NOT NULL,
  `nama_sertifikasi` varchar(255) DEFAULT NULL,
  `nomor_sertifikat` varchar(100) DEFAULT NULL,
  `penerbit` varchar(100) DEFAULT NULL COMMENT 'YPOK, FORKI, dll',
  `level` varchar(50) DEFAULT NULL COMMENT 'Level sertifikasi',
  `tanggal_terbit` date DEFAULT NULL,
  `tanggal_kadaluarsa` date DEFAULT NULL,
  `status` enum('valid','expired','permanent') DEFAULT 'valid',
  `file_sertifikat` varchar(255) DEFAULT NULL COMMENT 'Path file sertifikat',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `msh_id` (`msh_id`),
  KEY `idx_status` (`status`),
  CONSTRAINT `sertifikasi_msh_ibfk_1` FOREIGN KEY (`msh_id`) REFERENCES `master_sabuk_hitam` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- TABLE: kohai
-- Untuk data siswa/kohai (Kyu 1-10)
-- --------------------------------------------------------

CREATE TABLE `kohai` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kode_kohai` varchar(50) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `tempat_lahir` varchar(100) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `jenis_kelamin` enum('L','P') DEFAULT 'L',
  `tingkat_kyu` varchar(50) DEFAULT NULL COMMENT 'Kyu 1 sampai Kyu 10',
  `sabuk` varchar(50) DEFAULT NULL COMMENT 'Putih, Kuning, Orange, Hijau, Biru, Coklat',
  `dojo_cabang` varchar(100) DEFAULT NULL,
  `no_telp` varchar(20) DEFAULT NULL,
  `status` enum('Aktif','Non-Aktif','Meninggal') DEFAULT 'Aktif',
  `alamat` text DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `nama_wali` varchar(255) DEFAULT NULL COMMENT 'Nama orang tua/wali',
  `no_telp_wali` varchar(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_kohai` (`kode_kohai`),
  KEY `idx_nama` (`nama`),
  KEY `idx_tingkat_kyu` (`tingkat_kyu`),
  KEY `idx_sabuk` (`sabuk`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- TABLE: prestasi_kohai
-- Untuk menyimpan prestasi siswa/kohai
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
-- Untuk menyimpan sertifikasi ujian kenaikan sabuk
-- --------------------------------------------------------

CREATE TABLE `sertifikasi_kohai` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kohai_id` int(11) NOT NULL,
  `nama_sertifikasi` varchar(255) DEFAULT NULL,
  `nomor_sertifikat` varchar(100) DEFAULT NULL,
  `penerbit` varchar(100) DEFAULT NULL COMMENT 'YPOK, FORKI, dll',
  `tanggal_terbit` date DEFAULT NULL,
  `tanggal_kadaluarsa` date DEFAULT NULL,
  `status` enum('valid','expired','permanent') DEFAULT 'valid',
  `file_sertifikat` varchar(255) DEFAULT NULL COMMENT 'Path file sertifikat',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `kohai_id` (`kohai_id`),
  KEY `idx_status` (`status`),
  CONSTRAINT `sertifikasi_kohai_ibfk_1` FOREIGN KEY (`kohai_id`) REFERENCES `kohai` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- AUTO INCREMENT VALUES
-- --------------------------------------------------------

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

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

-- ========================================
-- END OF DATABASE STRUCTURE
-- ========================================
--
-- PETUNJUK INSTALASI:
-- ====================
--
-- 1. Buka phpMyAdmin di browser: http://localhost/phpmyadmin
--
-- 2. CARA 1 - Auto Create Database:
--    - Klik tab "Import" langsung
--    - Pilih file SQL ini
--    - Klik "Go"
--    - Database akan otomatis dibuat
--
-- 3. CARA 2 - Manual Create Database:
--    - Klik "New" di sidebar kiri
--    - Nama database: ypok_management
--    - Collation: utf8mb4_general_ci
--    - Klik "Create"
--    - Pilih database ypok_management
--    - Klik tab "Import"
--    - Pilih file SQL ini
--    - Klik "Go"
--
-- 4. Verifikasi Instalasi:
--    - Cek di sidebar kiri, harus ada 7 tabel:
--      ✓ users
--      ✓ master_sabuk_hitam
--      ✓ prestasi_msh
--      ✓ sertifikasi_msh
--      ✓ kohai
--      ✓ prestasi_kohai
--      ✓ sertifikasi_kohai
--
-- 5. Login Pertama Kali:
--    Username: admin
-- Akun dibuat lewat: php database/create_admin.php <username> <password>
--
-- ========================================
-- STRUKTUR DATABASE
-- ========================================
--
-- 📊 TABEL USERS
-- - Autentikasi dan manajemen user
-- - Role: admin, user
-- - Status: active, inactive
--
-- 👨‍🎓 TABEL MASTER_SABUK_HITAM (MSH)
-- - Data Master Sabuk Hitam
-- - Tingkat: Dan 1 - Dan 9
-- - Status: aktif, non-aktif, meninggal
--
-- 🏆 TABEL PRESTASI_MSH
-- - Prestasi dan penghargaan MSH
-- - Relasi: CASCADE DELETE
--
-- 📜 TABEL SERTIFIKASI_MSH
-- - Sertifikasi resmi MSH
-- - Status: valid, expired, permanent
-- - Auto delete saat MSH dihapus
--
-- 👦 TABEL KOHAI
-- - Data siswa/kohai
-- - Tingkat: Kyu 1 - Kyu 10
-- - Sabuk: Putih, Kuning, Orange, Hijau, Biru, Coklat
-- - Status: Aktif, Non-Aktif, Meninggal
--
-- 🏆 TABEL PRESTASI_KOHAI
-- - Prestasi dan penghargaan kohai
-- - Relasi: CASCADE DELETE
--
-- 📜 TABEL SERTIFIKASI_KOHAI
-- - Sertifikasi ujian kenaikan sabuk
-- - Status: valid, expired, permanent
-- - Auto delete saat kohai dihapus
--
-- ========================================
-- FITUR DATABASE
-- ========================================
--
-- ✅ Foreign Key Constraints
-- ✅ Cascade Delete (hapus otomatis data terkait)
-- ✅ Auto Increment
-- ✅ Indexing untuk performa
-- ✅ UTF8MB4 Support (emoji & karakter khusus)
-- ✅ Timestamp Tracking
-- ✅ Enum untuk validasi data
-- ✅ Comment untuk dokumentasi
--
-- ========================================
-- CATATAN PENTING
-- ========================================
--
-- 1. Backup database secara berkala
-- 2. Gunakan password yang kuat
-- 3. Jangan hapus tabel users
-- 4. Foreign key akan auto delete data terkait
-- 5. File upload akan disimpan di folder uploads/
--
-- ========================================
