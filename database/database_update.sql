-- Tabel untuk Prestasi MSH
CREATE TABLE IF NOT EXISTS prestasi_msh (
    id INT PRIMARY KEY AUTO_INCREMENT,
    msh_id INT NOT NULL,
    nama_prestasi VARCHAR(255) NOT NULL,
    tingkat VARCHAR(50),
    tahun YEAR,
    penyelenggara VARCHAR(100),
    keterangan TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (msh_id) REFERENCES master_sabuk_hitam(id) ON DELETE CASCADE
);

-- Tabel untuk Sertifikasi MSH
CREATE TABLE IF NOT EXISTS sertifikasi_msh (
    id INT PRIMARY KEY AUTO_INCREMENT,
    msh_id INT NOT NULL,
    nama_sertifikasi VARCHAR(255) NOT NULL,
    nomor_sertifikat VARCHAR(100),
    penerbit VARCHAR(100),
    level VARCHAR(50),
    tanggal_terbit DATE,
    tanggal_kadaluarsa DATE,
    status ENUM('valid', 'expired', 'permanent') DEFAULT 'valid',
    file_sertifikat VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (msh_id) REFERENCES master_sabuk_hitam(id) ON DELETE CASCADE
);
