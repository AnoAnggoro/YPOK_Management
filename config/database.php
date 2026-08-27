<?php
/**
 * Koneksi database + konfigurasi aplikasi.
 *
 * Kredensial dibaca dari config/config.local.php yang tidak ikut masuk git.
 * Salin config.local.example.php menjadi config.local.php untuk memulai.
 */

$configFile = __DIR__ . '/config.local.php';

if (!file_exists($configFile)) {
    http_response_code(500);
    exit('Konfigurasi belum ada. Salin config/config.local.example.php menjadi config/config.local.php lalu isi datanya.');
}

$config = require $configFile;

define('APP_DEBUG', !empty($config['debug']));
define('ALLOW_REGISTRATION', !empty($config['allow_registration']));

// Di server, error tidak boleh tampil ke pengunjung: isinya bisa memuat query,
// path server, dan detail lain yang berguna untuk penyerang.
ini_set('display_errors', APP_DEBUG ? '1' : '0');
ini_set('log_errors', '1');
error_reporting(APP_DEBUG ? E_ALL : E_ALL & ~E_NOTICE & ~E_DEPRECATED);

try {
    $pdo = new PDO(
        "mysql:host={$config['db_host']};dbname={$config['db_name']};charset=utf8mb4",
        $config['db_user'],
        $config['db_pass'],
        [
            PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
            // ATTR_EMULATE_PREPARES sengaja dibiarkan default (true): sebagian
            // query memakai satu placeholder bernama berkali-kali, yang hanya
            // sah pada mode emulasi. Perlindungan injeksi datang dari query
            // berparameter + charset utf8mb4 di DSN, bukan dari flag ini.
        ]
    );
} catch (PDOException $e) {
    // Pesan asli hanya ke log, bukan ke layar (memuat host/user/nama database).
    error_log('Koneksi database gagal: ' . $e->getMessage());
    http_response_code(500);
    exit(APP_DEBUG ? 'Koneksi database gagal: ' . $e->getMessage() : 'Koneksi database gagal.');
}

// Cookie sesi tidak boleh terbaca JavaScript, dan hanya lewat HTTPS saat online.
if (session_status() === PHP_SESSION_NONE) {
    session_set_cookie_params([
        'httponly' => true,
        'secure'   => !empty($_SERVER['HTTPS']),
        'samesite' => 'Lax',
    ]);
    session_start();
}
