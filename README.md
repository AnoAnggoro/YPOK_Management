# YPOK Management System

Sistem manajemen internal **Yayasan Pendidikan Olah Raga Karate (YPOK)**: pendataan
anggota, keuangan, kegiatan, legalitas, dan toko perlengkapan.

Dibangun dengan PHP native + MySQL, tanpa framework dan tanpa dependensi eksternal
saat runtime (Chart.js di-host lokal).

## Fitur

| Modul | Isi |
|---|---|
| Dashboard | 11 kartu statistik, 8 grafik (keuangan, prestasi, pendaftaran, gender, legalitas) |
| Master Data | Master Sabuk Hitam (MSH), Kohai, Lokasi/Dojo |
| Keuangan | Pembayaran, transaksi toko, laporan keuangan, ekspor PDF |
| Kegiatan | Penjadwalan, peserta, laporan kegiatan |
| Legalitas | Dokumen legal yayasan, pengurus, masa berlaku |
| Pendaftaran | Alur pendaftaran MSH & Kohai dengan status persetujuan |
| Toko | Katalog produk, varian, transaksi, struk |

Antarmuka responsif (mobile, tablet, desktop) dan dapat dipasang sebagai PWA.

## Menjalankan secara lokal

Butuh PHP 8+, MySQL/MariaDB, dan Apache (mis. XAMPP).

```bash
# 1. Letakkan project di document root, lalu siapkan konfigurasi
cp config/config.local.example.php config/config.local.php
# edit config/config.local.php: isi db_host, db_name, db_user, db_pass

# 2. Buat database, lalu impor skema
mysql -u root -p ypok_db < database/database.sql

# 3. Buat akun admin pertama (hanya lewat terminal)
php database/create_admin.php admin "PasswordAndaYangKuat"
```

Buka aplikasinya di browser, lalu login dengan akun tadi.

## Konfigurasi

Semua pengaturan khusus mesin ada di `config/config.local.php`, yang **tidak ikut
masuk git** supaya kredensial tidak pernah ter-publish.

| Kunci | Keterangan |
|---|---|
| `db_host`, `db_name`, `db_user`, `db_pass` | Koneksi database |
| `debug` | `true` hanya di komputer sendiri. Di server wajib `false` agar pesan error tidak tampil ke pengunjung |
| `allow_registration` | `false` secara default. Lihat catatan di bawah |

### Kenapa registrasi mandiri ditutup

Kolom `role` tersimpan di sesi tapi belum dipakai untuk membatasi akses halaman
mana pun, jadi akun `user` biasa tetap dapat melihat dan mengubah seluruh data.
Selama pembatasan per-role belum ada, registrasi publik dibiarkan tertutup dan
akun dibuat manual lewat `database/create_admin.php`.

## Catatan keamanan

- Kredensial database tidak pernah masuk repo; `config/config.local.php` diabaikan git
- Folder `config/` dan `database/` diblokir dari akses web lewat `.htaccess`
- Berkas di `uploads/` tidak dapat dieksekusi sebagai skrip
- Skrip pembuatan admin dan migrasi database hanya bisa dijalankan lewat terminal
- Password disimpan sebagai hash `password_hash()`, sesi diperbarui saat login
- Berkas unggahan anggota (foto & dokumen) tidak ikut masuk repo

## Struktur

```
actions/      Pemroses form & endpoint AJAX
assets/       CSS, JS, ikon
components/   Bagian tampilan yang dipakai berulang (sidebar)
config/       Koneksi database & konfigurasi (tidak untuk publik)
database/     Skema SQL & skrip pemeliharaan (tidak untuk publik)
export/       Pembuat laporan PDF
uploads/      Berkas unggahan pengguna (tidak masuk repo)
```
