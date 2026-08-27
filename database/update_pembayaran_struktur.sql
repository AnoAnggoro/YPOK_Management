-- Update struktur tabel pembayaran untuk mendukung nama kohai universal dan pembayaran sebagian
-- Tanggal: 2026-02-12

-- Tambah kolom nama_kohai sebagai pengganti kohai_id (untuk input nama universal)
ALTER TABLE pembayaran
ADD COLUMN nama_kohai VARCHAR(255) DEFAULT NULL AFTER kohai_id;

-- Tambah kolom untuk pembayaran sebagian
ALTER TABLE pembayaran
ADD COLUMN total_tagihan DECIMAL(15,2) DEFAULT NULL AFTER jumlah;

ALTER TABLE pembayaran
ADD COLUMN nominal_dibayar DECIMAL(15,2) DEFAULT NULL AFTER total_tagihan;

ALTER TABLE pembayaran
ADD COLUMN sisa DECIMAL(15,2) DEFAULT NULL AFTER nominal_dibayar;

-- Migrasi data existing: copy nama dari tabel kohai ke nama_kohai
UPDATE pembayaran p
LEFT JOIN kohai k ON p.kohai_id = k.id
SET p.nama_kohai = k.nama
WHERE p.kohai_id IS NOT NULL;

-- Note: kohai_id tetap dipertahankan untuk backward compatibility
-- Tapi kedepannya akan menggunakan nama_kohai untuk input manual
