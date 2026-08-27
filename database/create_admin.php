<?php
/**
 * Membuat / mereset akun admin.
 *
 * HANYA bisa dijalankan lewat terminal, tidak lewat browser:
 *   php database/create_admin.php <username> <password>
 *
 * Pendahulunya (create_default_user.php & fix_login.php) bisa diakses lewat URL
 * tanpa login, sehingga siapa pun dapat membuat admin atau mereset password
 * user mana pun. Karena itu keduanya dihapus.
 */

if (PHP_SAPI !== 'cli') {
    http_response_code(404);
    exit();
}

require_once __DIR__ . '/../config/database.php';

$username = $argv[1] ?? null;
$password = $argv[2] ?? null;

if (!$username || !$password) {
    fwrite(STDERR, "Cara pakai: php database/create_admin.php <username> <password>\n");
    exit(1);
}

if (strlen($password) < 8) {
    fwrite(STDERR, "Password minimal 8 karakter.\n");
    exit(1);
}

$lemah = ['password', '12345678', 'qwerty123', 'rahasia123'];
if (in_array(strtolower($password), $lemah, true) || stripos($password, 'admin') !== false) {
    fwrite(STDERR, "Password terlalu mudah ditebak: jangan memuat kata 'admin' atau kata umum." . PHP_EOL);
    exit(1);
}

$hash = password_hash($password, PASSWORD_DEFAULT);

$stmt = $pdo->prepare("SELECT id FROM users WHERE username = ?");
$stmt->execute([$username]);
$id = $stmt->fetchColumn();

if ($id) {
    $pdo->prepare("UPDATE users SET password = ? WHERE id = ?")->execute([$hash, $id]);
    echo "Password untuk '{$username}' berhasil diperbarui.\n";
} else {
    $pdo->prepare(
        "INSERT INTO users (username, password, nama_lengkap, role, created_at)
         VALUES (?, ?, ?, 'admin', NOW())"
    )->execute([$username, $hash, 'Administrator']);
    echo "Akun admin '{$username}' berhasil dibuat.\n";
}
