-- Tabel untuk menyimpan variasi produk
CREATE TABLE IF NOT EXISTS `produk_variasi` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `produk_id` int(11) NOT NULL,
  `nama_variasi` varchar(100) NOT NULL COMMENT 'Contoh: Ukuran, Warna',
  `nilai_variasi` varchar(100) NOT NULL COMMENT 'Contoh: S, M, L, XL atau Merah, Biru',
  `stok` int(11) NOT NULL DEFAULT 0,
  `harga_tambahan` decimal(10,2) DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `produk_id` (`produk_id`),
  CONSTRAINT `fk_produk_variasi` FOREIGN KEY (`produk_id`) REFERENCES `produk_toko` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabel untuk menyimpan kategori produk
CREATE TABLE IF NOT EXISTS `kategori_produk` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nama_kategori` varchar(100) NOT NULL UNIQUE,
  `deskripsi` text DEFAULT NULL,
  `icon` varchar(50) DEFAULT '📦',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insert kategori default
INSERT INTO `kategori_produk` (`nama_kategori`, `deskripsi`, `icon`) VALUES
('Seragam (Karate Gi)', 'Pakaian latihan karate resmi', '🥋'),
('Pelindung', 'Alat pelindung tubuh untuk latihan', '🛡️'),
('Senjata Latihan', 'Peralatan senjata untuk latihan kata', '⚔️'),
('Sabuk', 'Sabuk tingkat karate', '🥋'),
('Merchandise', 'Produk merchandise YPOK', '🎁'),
('Aksesoris', 'Aksesoris pendukung latihan', '👕'),
('Perlengkapan', 'Perlengkapan latihan lainnya', '🎒');

-- Alter table produk_toko untuk menambah kolom has_variasi
ALTER TABLE `produk_toko` 
ADD COLUMN `has_variasi` TINYINT(1) DEFAULT 0 COMMENT '0=tidak ada variasi, 1=ada variasi' AFTER `stok`,
ADD COLUMN `status` VARCHAR(50) DEFAULT 'Tersedia' COMMENT 'Tersedia, Pre Order, Habis' AFTER `has_variasi`;

-- Alter table produk_toko untuk foreign key kategori
ALTER TABLE `produk_toko` 
MODIFY COLUMN `kategori` varchar(100) DEFAULT NULL;

-- Alter table transaksi_toko untuk menambah kolom variasi_info
ALTER TABLE `transaksi_toko` 
ADD COLUMN `variasi_info` VARCHAR(255) DEFAULT NULL COMMENT 'Info variasi yang dibeli' AFTER `catatan`;

-- Cek dan perbaiki kolom status jika belum ada atau tipe data salah
ALTER TABLE `produk_toko` 
MODIFY COLUMN `status` VARCHAR(50) DEFAULT 'Tersedia' COMMENT 'Tersedia, Pre Order, Habis';

-- Update produk yang belum punya status
UPDATE `produk_toko` SET `status` = 'Tersedia' WHERE `status` IS NULL OR `status` = '';
