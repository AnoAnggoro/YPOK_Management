CREATE DATABASE IF NOT EXISTS ypok_management;
USE ypok_management;

CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    nama_lengkap VARCHAR(100) NOT NULL,
    role ENUM('admin', 'msh', 'kohai') DEFAULT 'kohai',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE master_sabuk_hitam (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    nama VARCHAR(100) NOT NULL,
    tingkat_sabuk VARCHAR(50),
    nomor_sertifikat VARCHAR(50),
    tanggal_lulus DATE,
    foto VARCHAR(255),
    alamat TEXT,
    no_telp VARCHAR(20),
    email VARCHAR(100),
    status ENUM('aktif', 'non-aktif') DEFAULT 'aktif',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE kohai (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    nama VARCHAR(100) NOT NULL,
    tanggal_lahir DATE,
    jenis_kelamin ENUM('L', 'P'),
    alamat TEXT,
    no_telp VARCHAR(20),
    email VARCHAR(100),
    tingkat_sabuk VARCHAR(50),
    msh_pembimbing INT,
    tanggal_bergabung DATE,
    foto VARCHAR(255),
    status ENUM('aktif', 'non-aktif') DEFAULT 'aktif',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (msh_pembimbing) REFERENCES master_sabuk_hitam(id)
);

CREATE TABLE lokasi (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nama_lokasi VARCHAR(100) NOT NULL,
    alamat TEXT,
    koordinat VARCHAR(100),
    kota VARCHAR(50),
    provinsi VARCHAR(50),
    kapasitas INT,
    fasilitas TEXT,
    status ENUM('aktif', 'non-aktif') DEFAULT 'aktif',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE pembayaran (
    id INT PRIMARY KEY AUTO_INCREMENT,
    kohai_id INT,
    jenis_pembayaran ENUM('iuran_bulanan', 'pendaftaran', 'ujian', 'lainnya'),
    jumlah DECIMAL(10,2),
    tanggal_bayar DATE,
    bulan_periode VARCHAR(20),
    metode_pembayaran VARCHAR(50),
    bukti_pembayaran VARCHAR(255),
    status ENUM('lunas', 'pending', 'belum_bayar') DEFAULT 'pending',
    keterangan TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (kohai_id) REFERENCES kohai(id)
);

CREATE TABLE legalitas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    jenis_dokumen VARCHAR(100),
    nomor_dokumen VARCHAR(100),
    tanggal_terbit DATE,
    tanggal_kadaluarsa DATE,
    instansi_penerbit VARCHAR(100),
    file_dokumen VARCHAR(255),
    status ENUM('aktif', 'kadaluarsa', 'proses') DEFAULT 'aktif',
    keterangan TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE pendaftaran (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nama VARCHAR(100) NOT NULL,
    jenis_pendaftaran ENUM('msh', 'kohai'),
    tanggal_lahir DATE,
    jenis_kelamin ENUM('L', 'P'),
    alamat TEXT,
    no_telp VARCHAR(20),
    email VARCHAR(100),
    foto VARCHAR(255),
    berkas_persyaratan TEXT,
    status ENUM('pending', 'disetujui', 'ditolak') DEFAULT 'pending',
    keterangan TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE produk_toko (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nama_produk VARCHAR(100) NOT NULL,
    kategori VARCHAR(50),
    harga DECIMAL(10,2),
    stok INT DEFAULT 0,
    deskripsi TEXT,
    foto VARCHAR(255),
    status ENUM('tersedia', 'habis') DEFAULT 'tersedia',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE transaksi_toko (
    id INT PRIMARY KEY AUTO_INCREMENT,
    produk_id INT,
    pembeli VARCHAR(100),
    jumlah INT,
    total_harga DECIMAL(10,2),
    tanggal_transaksi DATE,
    metode_pembayaran VARCHAR(50),
    status ENUM('selesai', 'pending', 'batal') DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (produk_id) REFERENCES produk_toko(id)
);

CREATE TABLE kegiatan (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nama_kegiatan VARCHAR(100) NOT NULL,
    jenis_kegiatan VARCHAR(50),
    tanggal_kegiatan DATE,
    lokasi_id INT,
    peserta TEXT,
    biaya DECIMAL(10,2),
    dokumentasi TEXT,
    keterangan TEXT,
    status ENUM('terlaksana', 'akan_datang', 'dibatalkan') DEFAULT 'akan_datang',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (lokasi_id) REFERENCES lokasi(id)
);

-- Create transaksi table for financial records

CREATE TABLE IF NOT EXISTS `transaksi` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tanggal` date NOT NULL,
  `jenis` enum('pemasukan','pengeluaran') NOT NULL,
  `kategori` varchar(100) DEFAULT NULL,
  `keterangan` text NOT NULL,
  `jumlah` decimal(15,2) NOT NULL,
  `saldo` decimal(15,2) DEFAULT 0.00,
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_tanggal` (`tanggal`),
  KEY `idx_jenis` (`jenis`),
  KEY `created_by` (`created_by`),
  CONSTRAINT `fk_transaksi_user` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Insert sample data (optional)
INSERT INTO `transaksi` (`tanggal`, `jenis`, `kategori`, `keterangan`, `jumlah`, `saldo`, `created_by`) VALUES
('2024-01-01', 'pemasukan', 'Donasi', 'Donasi dari Alumni', 5000000.00, 5000000.00, 1),
('2024-01-05', 'pengeluaran', 'Operasional', 'Pembelian ATK', 500000.00, 4500000.00, 1),
('2024-01-10', 'pemasukan', 'Infaq', 'Infaq Jum\'at', 1000000.00, 5500000.00, 1),
('2024-01-15', 'pengeluaran', 'Konsumsi', 'Konsumsi Rapat', 300000.00, 5200000.00, 1);


-- Akun admin TIDAK diseed di sini. Buat lewat terminal:
--   php database/create_admin.php <username> <password>
-- Alasan: kredensial default di dump SQL ikut terpublikasi bersama repo,
-- dan hash MD5 tidak cocok dengan password_verify() yang dipakai aplikasi.
