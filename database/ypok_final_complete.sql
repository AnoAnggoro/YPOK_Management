-- ========================================
-- YPOK MANAGEMENT SYSTEM - COMPLETE DATABASE
-- ========================================
-- Database: ypok_management
-- Version: 2.0 FINAL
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
  `kode_msh` varchar(50) DEFAULT NULL COMMENT 'Nomor MSH',
  `nama` varchar(255) NOT NULL,
  `tempat_lahir` varchar(100) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `jenis_kelamin` enum('L','P') DEFAULT 'L',
  `tingkat_sabuk` varchar(50) DEFAULT NULL COMMENT 'Dan 1 sampai Dan 9',
  `tanggal_lulus` date DEFAULT NULL COMMENT 'Tanggal kelulusan ujian / Tanggal lahir temporary',
  `nomor_ijazah` varchar(100) DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `no_telp` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL COMMENT 'Digunakan untuk menyimpan dojo/cabang temporary',
  `status` enum('aktif','non-aktif','meninggal') DEFAULT 'aktif',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_msh` (`kode_msh`),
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
  `level` varchar(50) DEFAULT NULL COMMENT 'Level sertifikasi (Dan 1-9)',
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
-- 2. CARA IMPORT:
--    - Klik tab "Import"
--    - Pilih file SQL ini
--    - Klik "Go"
--    - Database akan otomatis dibuat
--
-- 3. Verifikasi Instalasi:
--    Cek di sidebar kiri, harus ada 7 tabel:
--    ✓ users (1 record - admin)
--    ✓ master_sabuk_hitam
--    ✓ prestasi_msh
--    ✓ sertifikasi_msh
--    ✓ kohai
--    ✓ prestasi_kohai
--    ✓ sertifikasi_kohai
--
-- 4. Login Pertama Kali:
--    Username: admin
-- Akun dibuat lewat: php database/create_admin.php <username> <password>
--
-- 5. PENTING - CASCADE DELETE SUDAH AKTIF:
--    ✅ Hapus MSH = otomatis hapus prestasi & sertifikasi MSH
--    ✅ Hapus Kohai = otomatis hapus prestasi & sertifikasi Kohai
--
-- ========================================
-- STRUKTUR DATABASE
-- ========================================
--
-- 📊 TABLE USERS
-- - id, username, password, nama_lengkap, email
-- - role: admin, user
-- - status: active, inactive
--
-- 👨‍🎓 TABLE MASTER_SABUK_HITAM (MSH)
-- - id, nomor_sertifikat, nama, tempat_lahir, tanggal_lahir
-- - jenis_kelamin, tingkat_sabuk (Dan 1-9)
-- - tanggal_lulus, nomor_ijazah, foto, alamat
-- - no_telp, email (temporary untuk dojo), status
--
-- 🏆 TABLE PRESTASI_MSH
-- - id, msh_id (FK), nama_prestasi
-- - CASCADE DELETE: auto hapus saat MSH dihapus
--
-- 📜 TABLE SERTIFIKASI_MSH
-- - id, msh_id (FK), nama_sertifikasi, nomor_sertifikat
-- - penerbit, level, tanggal_terbit, tanggal_kadaluarsa
-- - status: valid, expired, permanent
-- - CASCADE DELETE: auto hapus saat MSH dihapus
--
-- 👦 TABLE KOHAI
-- - id, kode_kohai, nama, tempat_lahir, tanggal_lahir
-- - jenis_kelamin, tingkat_kyu (Kyu 1-10)
-- - sabuk (Putih, Kuning, Orange, Hijau, Biru, Coklat)
-- - dojo_cabang, no_telp, status, alamat, foto
-- - nama_wali, no_telp_wali
--
-- 🏆 TABLE PRESTASI_KOHAI
-- - id, kohai_id (FK), nama_prestasi
-- - CASCADE DELETE: auto hapus saat Kohai dihapus
--
-- 📜 TABLE SERTIFIKASI_KOHAI
-- - id, kohai_id (FK), nama_sertifikasi, nomor_sertifikat
-- - penerbit, tanggal_terbit, tanggal_kadaluarsa
-- - status: valid, expired, permanent
-- - CASCADE DELETE: auto hapus saat Kohai dihapus
--
-- ========================================
-- FITUR DATABASE
-- ========================================
--
-- ✅ Foreign Key Constraints dengan CASCADE DELETE & UPDATE
-- ✅ Indexing untuk performa optimal
-- ✅ UTF8MB4 Support (emoji & karakter khusus)
-- ✅ Timestamp Tracking (created_at, updated_at)
-- ✅ ENUM untuk validasi data
-- ✅ UNIQUE KEY untuk mencegah duplikasi
-- ✅ Comment untuk dokumentasi field
-- ✅ Auto Increment
--
-- ========================================
-- CATATAN PENTING
-- ========================================
--
-- 1. ⚠️  Backup database secara berkala
-- 2. 🔐 Ganti password admin setelah install
-- 3. 🚫 Jangan hapus user admin (id=1)
-- 4. ⚡  CASCADE DELETE akan otomatis menghapus data terkait
-- 5. 📁 File upload akan disimpan di:
--    - uploads/msh/ (untuk foto MSH)
--    - uploads/kohai/ (untuk foto Kohai)
-- 6. 🔍 Gunakan search dengan keyword untuk pencarian cepat
-- 7. 📄 Pagination default 10 data per halaman
--
-- ========================================
-- TROUBLESHOOTING
-- ========================================
--
-- ERROR: Cannot delete or update a parent row
-- SOLUSI: Database ini sudah menggunakan CASCADE DELETE
--         Pastikan import SQL ini untuk fix masalah
--
-- ERROR: Column not found
-- SOLUSI: Pastikan semua tabel sudah dibuat dengan benar
--         Jalankan ulang SQL ini untuk reset database
--
-- ERROR: Duplicate entry
-- SOLUSI: Gunakan nomor/kode yang berbeda untuk setiap data
--
-- ========================================
