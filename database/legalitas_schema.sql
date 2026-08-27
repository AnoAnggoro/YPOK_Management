-- Tabel Informasi Yayasan
CREATE TABLE IF NOT EXISTS `informasi_yayasan` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nama_lengkap` varchar(255) NOT NULL,
  `nama_singkat` varchar(100) DEFAULT NULL,
  `tanggal_berdiri` date DEFAULT NULL,
  `status_hukum` varchar(100) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telepon` varchar(50) DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `visi` text DEFAULT NULL,
  `misi` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabel Pengurus (Updated)
CREATE TABLE IF NOT EXISTS `pengurus` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nik` varchar(50) DEFAULT NULL,
  `nama` varchar(255) NOT NULL,
  `tempat_lahir` varchar(100) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `jabatan` varchar(100) NOT NULL,
  `periode` varchar(50) DEFAULT NULL,
  `tanggal_sk` date DEFAULT NULL,
  `no_sk` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telepon` varchar(50) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `pendidikan_terakhir` varchar(100) DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `foto_url` text DEFAULT NULL,
  `status` enum('Aktif','Tidak Aktif') DEFAULT 'Aktif',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabel Legalitas (Update - tambah field is_permanent)
ALTER TABLE `legalitas` 
ADD COLUMN IF NOT EXISTS `keterangan` text DEFAULT NULL AFTER `status`,
ADD COLUMN IF NOT EXISTS `is_permanent` tinyint(1) DEFAULT 0 AFTER `keterangan`;

-- Insert data sample informasi yayasan
INSERT INTO `informasi_yayasan` (`nama_lengkap`, `nama_singkat`, `tanggal_berdiri`, `status_hukum`, `alamat`, `email`, `telepon`, `website`, `visi`) VALUES
('Yayasan Pemberdayaan Orang Kerdil', 'YPOK', '2010-01-15', 'Terdaftar', 'Jl. Contoh No. 123, Jakarta', 'info@ypok.org', '021-1234567', 'www.ypok.org', 'Menjadi yayasan terdepan dalam pemberdayaan dan advokasi hak-hak penyandang disabilitas')
ON DUPLICATE KEY UPDATE `id`=`id`;

-- Insert data sample pengurus (Updated)
INSERT INTO `pengurus` (`nik`, `nama`, `tempat_lahir`, `tanggal_lahir`, `jabatan`, `periode`, `no_sk`, `tanggal_sk`, `email`, `telepon`, `alamat`, `pendidikan_terakhir`, `status`) VALUES
('3201234567890123', 'Dr. Ahmad Santoso', 'Jakarta', '1975-05-12', 'Ketua Umum', '2020-2025', 'SK/YPOK/001/2020', '2020-01-15', 'ahmad@ypok.org', '081234567890', 'Jakarta Selatan', 'S3 Manajemen Olahraga', 'Aktif'),
('3201234567890124', 'Siti Nurhaliza, S.Sos', 'Bandung', '1980-08-20', 'Wakil Ketua', '2020-2025', 'SK/YPOK/002/2020', '2020-01-15', 'siti@ypok.org', '081234567891', 'Bandung', 'S2 Ilmu Sosial', 'Aktif'),
('3201234567890125', 'Budi Hartono, SE', 'Surabaya', '1978-03-10', 'Sekretaris Jenderal', '2020-2025', 'SK/YPOK/003/2020', '2020-01-15', 'budi@ypok.org', '081234567892', 'Surabaya', 'S1 Ekonomi', 'Aktif')
ON DUPLICATE KEY UPDATE `id`=`id`;
