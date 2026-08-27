-- Menambahkan kolom agregat untuk statistik provinsi
-- Tanggal: 21 Februari 2026

-- 1. Tambahkan kolom baru ke tabel provinsi
ALTER TABLE provinsi 
ADD COLUMN IF NOT EXISTS total_dojo INT DEFAULT 0 COMMENT 'Total dojo di provinsi ini',
ADD COLUMN IF NOT EXISTS total_anggota INT DEFAULT 0 COMMENT 'Total semua anggota dari semua dojo',
ADD COLUMN IF NOT EXISTS anggota_aktif INT DEFAULT 0 COMMENT 'Total anggota aktif dari semua dojo',
ADD COLUMN IF NOT EXISTS anggota_non_aktif INT DEFAULT 0 COMMENT 'Total anggota non aktif dari semua dojo';

-- 2. Update data yang sudah ada dengan menghitung dari tabel dojo
UPDATE provinsi p
SET 
    total_dojo = (
        SELECT COUNT(*) 
        FROM dojo 
        WHERE provinsi_id = p.id
    ),
    total_anggota = (
        SELECT COALESCE(SUM(total_anggota), 0) 
        FROM dojo 
        WHERE provinsi_id = p.id
    ),
    anggota_aktif = (
        SELECT COALESCE(SUM(anggota_aktif), 0) 
        FROM dojo 
        WHERE provinsi_id = p.id
    ),
    anggota_non_aktif = (
        SELECT COALESCE(SUM(anggota_non_aktif), 0) 
        FROM dojo 
        WHERE provinsi_id = p.id
    );

-- 3. Buat stored procedure untuk update agregat provinsi
DELIMITER $$

DROP PROCEDURE IF EXISTS update_provinsi_stats$$

CREATE PROCEDURE update_provinsi_stats(IN p_provinsi_id INT)
BEGIN
    UPDATE provinsi 
    SET 
        total_dojo = (
            SELECT COUNT(*) 
            FROM dojo 
            WHERE provinsi_id = p_provinsi_id
        ),
        total_anggota = (
            SELECT COALESCE(SUM(total_anggota), 0) 
            FROM dojo 
            WHERE provinsi_id = p_provinsi_id
        ),
        anggota_aktif = (
            SELECT COALESCE(SUM(anggota_aktif), 0) 
            FROM dojo 
            WHERE provinsi_id = p_provinsi_id
        ),
        anggota_non_aktif = (
            SELECT COALESCE(SUM(anggota_non_aktif), 0) 
            FROM dojo 
            WHERE provinsi_id = p_provinsi_id
        )
    WHERE id = p_provinsi_id;
END$$

DELIMITER ;

-- 4. Buat trigger untuk INSERT dojo
DELIMITER $$

DROP TRIGGER IF EXISTS after_dojo_insert$$

CREATE TRIGGER after_dojo_insert
AFTER INSERT ON dojo
FOR EACH ROW
BEGIN
    CALL update_provinsi_stats(NEW.provinsi_id);
END$$

DELIMITER ;

-- 5. Buat trigger untuk UPDATE dojo
DELIMITER $$

DROP TRIGGER IF EXISTS after_dojo_update$$

CREATE TRIGGER after_dojo_update
AFTER UPDATE ON dojo
FOR EACH ROW
BEGIN
    -- Update provinsi lama jika provinsi_id berubah
    IF OLD.provinsi_id != NEW.provinsi_id THEN
        CALL update_provinsi_stats(OLD.provinsi_id);
    END IF;
    
    -- Update provinsi baru
    CALL update_provinsi_stats(NEW.provinsi_id);
END$$

DELIMITER ;

-- 6. Buat trigger untuk DELETE dojo
DELIMITER $$

DROP TRIGGER IF EXISTS after_dojo_delete$$

CREATE TRIGGER after_dojo_delete
AFTER DELETE ON dojo
FOR EACH ROW
BEGIN
    CALL update_provinsi_stats(OLD.provinsi_id);
END$$

DELIMITER ;

-- Selesai! 
-- Kolom agregat sudah ditambahkan dan akan otomatis terupdate ketika ada perubahan data dojo
