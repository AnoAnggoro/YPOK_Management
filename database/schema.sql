CREATE TABLE IF NOT EXISTS `pendaftaran_msh` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `no_msh` varchar(20) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `foto_msh` varchar(255) DEFAULT NULL,
  `tempat_lahir` varchar(50) NOT NULL,
  `tanggal_lahir` date NOT NULL,
  `jenis_kelamin` enum('L','P') NOT NULL,
  `tingkat_dan` varchar(20) NOT NULL,
  `dojo_cabang` varchar(50) NOT NULL,
  `no_telp` varchar(15) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `alamat` text NOT NULL,
  `status` enum('Pending','Aktif','Tidak Aktif') DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `pendaftaran_kohai` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `no_kohai` varchar(20) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `foto_kohai` varchar(255) DEFAULT NULL,
  `tempat_lahir` varchar(50) NOT NULL,
  `tanggal_lahir` date NOT NULL,
  `jenis_kelamin` enum('L','P') NOT NULL,
  `no_telp` varchar(15) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `alamat` text NOT NULL,
  `nama_wali` varchar(100) NOT NULL,
  `no_telp_wali` varchar(15) NOT NULL,
  `status` enum('Pending','Aktif','Tidak Aktif') DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabel Master Sabuk Hitam (jika belum ada)
CREATE TABLE IF NOT EXISTS `master_sabuk_hitam` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `no_msh` varchar(20) NOT NULL UNIQUE,
  `nama` varchar(100) NOT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `tempat_lahir` varchar(50) NOT NULL,
  `tanggal_lahir` date NOT NULL,
  `jenis_kelamin` enum('L','P') NOT NULL,
  `tingkat_dan` varchar(20) NOT NULL,
  `dojo_cabang` varchar(50) NOT NULL,
  `no_telp` varchar(15) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `alamat` text NOT NULL,
  `status` enum('Aktif','Tidak Aktif') DEFAULT 'Aktif',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabel Kohai Utama (jika belum ada)
CREATE TABLE IF NOT EXISTS `kohai` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kode_kohai` varchar(20) NOT NULL UNIQUE,
  `nama` varchar(100) NOT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `tempat_lahir` varchar(50) NOT NULL,
  `tanggal_lahir` date NOT NULL,
  `jenis_kelamin` enum('L','P') NOT NULL,
  `no_telp` varchar(15) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `alamat` text NOT NULL,
  `nama_wali` varchar(100) NOT NULL,
  `no_telp_wali` varchar(15) NOT NULL,
  `status` enum('Aktif','Tidak Aktif') DEFAULT 'Aktif',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
