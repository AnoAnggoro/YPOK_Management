<?php
/**
 * Salin file ini menjadi config/config.local.php lalu isi sesuai server Anda.
 *
 * config.local.php TIDAK ikut masuk git (lihat .gitignore) supaya kredensial
 * asli tidak pernah ter-publish ke repo.
 */

return [
    'db_host' => 'localhost',
    'db_name' => 'ypok_db',
    'db_user' => 'ypok_user',
    'db_pass' => '',

    // true hanya di komputer sendiri. Di server WAJIB false supaya pesan error
    // (yang bisa memuat query & path server) tidak tampil ke pengunjung.
    'debug' => false,

    // Registrasi mandiri lewat halaman register.php.
    // Biarkan false: role tidak dipakai untuk membatasi apa pun, jadi setiap
    // akun yang mendaftar langsung bisa melihat & mengubah semua data.
    // Akun baru dibuat lewat: php database/create_admin.php <user> <password>
    'allow_registration' => false,
];
