-- Tabel Produk Toko
CREATE TABLE IF NOT EXISTS `produk_toko` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kode_produk` varchar(50) NOT NULL,
  `nama_produk` varchar(255) NOT NULL,
  `kategori` varchar(100) DEFAULT NULL,
  `harga` decimal(15,2) NOT NULL,
  `stok` int(11) NOT NULL DEFAULT 0,
  `deskripsi` text,
  `gambar` varchar(255) DEFAULT NULL,
  `spesifikasi` text,
  `status` enum('Tersedia','Pre Order','Habis') DEFAULT 'Tersedia',
  `has_variasi` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_produk` (`kode_produk`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabel Transaksi Toko
CREATE TABLE IF NOT EXISTS `transaksi_toko` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_transaksi` varchar(50) NOT NULL,
  `produk_id` int(11) NOT NULL,
  `pembeli` varchar(255) NOT NULL,
  `lokasi` varchar(255) NOT NULL,
  `alamat` text,
  `jumlah` int(11) NOT NULL,
  `total_harga` decimal(15,2) NOT NULL,
  `metode_pembayaran` enum('Transfer','Tunai','E-Wallet') NOT NULL,
  `tanggal` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `catatan` text,
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_transaksi` (`id_transaksi`),
  KEY `produk_id` (`produk_id`),
  FOREIGN KEY (`produk_id`) REFERENCES `produk_toko` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabel Variasi Produk
CREATE TABLE IF NOT EXISTS `produk_variasi` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `produk_id` int(11) NOT NULL,
  `atribut_1` varchar(100) DEFAULT NULL,
  `nilai_1` varchar(100) DEFAULT NULL,
  `atribut_2` varchar(100) DEFAULT NULL,
  `nilai_2` varchar(100) DEFAULT NULL,
  `stok` int(11) NOT NULL DEFAULT 0,
  `harga_tambahan` decimal(15,2) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `produk_id` (`produk_id`),
  FOREIGN KEY (`produk_id`) REFERENCES `produk_toko` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Update tabel produk_toko
ALTER TABLE `produk_toko` 
ADD COLUMN `spesifikasi` text AFTER `deskripsi`,
ADD COLUMN `status` enum('Tersedia','Pre Order','Habis') DEFAULT 'Tersedia' AFTER `stok`,
ADD COLUMN `has_variasi` tinyint(1) DEFAULT 0 AFTER `status`;

-- Insert sample data produk
INSERT INTO `produk_toko` (`kode_produk`, `nama_produk`, `kategori`, `harga`, `stok`, `deskripsi`) VALUES
('YPOK-001', 'Seragam Pramuka Putra', 'Seragam', 150000, 25, 'Seragam pramuka lengkap untuk putra'),
('YPOK-002', 'Seragam Pramuka Putri', 'Seragam', 150000, 30, 'Seragam pramuka lengkap untuk putri'),
('YPOK-003', 'Topi Pramuka', 'Aksesoris', 35000, 50, 'Topi pramuka standar nasional'),
('YPOK-004', 'Tenda Camping 4 Orang', 'Perlengkapan', 850000, 8, 'Tenda camping kapasitas 4 orang'),
('YPOK-005', 'Sleeping Bag', 'Perlengkapan', 200000, 15, 'Sleeping bag untuk camping'),
('YPOK-006', 'Tongkat Pramuka', 'Aksesoris', 25000, 40, 'Tongkat pramuka kayu jati'),
('YPOK-007', 'Buku Panduan SKU', 'Buku', 45000, 60, 'Buku panduan Syarat Kecakapan Umum'),
('YPOK-008', 'Kaos YPOK', 'Merchandise', 75000, 100, 'Kaos merchandise YPOK');
