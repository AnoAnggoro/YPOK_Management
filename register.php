<?php
require_once 'config/database.php';

if (!ALLOW_REGISTRATION) {
    header('Location: index.php');
    exit();
}

// Redirect if already logged in
if(isset($_SESSION['user_id'])) {
    header('Location: dashboard.php');
    exit();
}
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registrasi - YPOK Management System</title>
    <link rel="stylesheet" href="assets/css/login.css">
    <link rel="stylesheet" href="assets/css/responsive.css">
    <link rel="icon" href="assets/icons/logo-ypok-192.png">
</head>
<body>
    <div class="login-wrapper">
        <div class="login-container register-container">
            <div class="login-box">
                <div class="logo-section">
                    <img class="karate-icon" src="assets/icons/logo-ypok-192.png" alt="Logo YPOK">
                    <h2>Daftar Akun Baru</h2>
                    <p class="subtitle">Lengkapi form untuk membuat akun</p>
                </div>
                
                <?php if(isset($_GET['error'])): ?>
                    <div class="alert alert-error">
                        <span class="alert-icon">⚠️</span>
                        <span class="alert-text">
                            <?php 
                            switch($_GET['error']) {
                                case 'empty':
                                    echo 'Semua field harus diisi';
                                    break;
                                case 'username_exists':
                                    echo 'Username sudah digunakan';
                                    break;
                                case 'password_mismatch':
                                    echo 'Password dan konfirmasi password tidak sama';
                                    break;
                                case 'password_short':
                                    echo 'Password minimal 6 karakter';
                                    break;
                                default:
                                    echo 'Terjadi kesalahan, silakan coba lagi';
                            }
                            ?>
                        </span>
                    </div>
                <?php endif; ?>
                
                <form action="actions/register_action.php" method="POST" class="login-form">
                    <div class="form-group">
                        <label for="nama_lengkap">Nama Lengkap *</label>
                        <div class="input-wrapper">
                            <span class="input-icon">👤</span>
                            <input type="text" id="nama_lengkap" name="nama_lengkap" placeholder="Masukkan nama lengkap" required>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label for="username">Username *</label>
                        <div class="input-wrapper">
                            <span class="input-icon">📝</span>
                            <input type="text" id="username" name="username" placeholder="Pilih username" required>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label for="password">Password *</label>
                        <div class="input-wrapper">
                            <span class="input-icon">🔒</span>
                            <input type="password" id="password" name="password" placeholder="Minimal 6 karakter" required>
                            <span class="toggle-password" onclick="togglePassword('password')">👁️</span>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label for="password_confirm">Konfirmasi Password *</label>
                        <div class="input-wrapper">
                            <span class="input-icon">🔐</span>
                            <input type="password" id="password_confirm" name="password_confirm" placeholder="Ulangi password" required>
                            <span class="toggle-password" onclick="togglePassword('password_confirm')">👁️</span>
                        </div>
                    </div>
                    
                    <button type="submit" class="btn-login">
                        <span>Daftar</span>
                        <span class="btn-arrow">→</span>
                    </button>
                </form>
                
                <div class="divider">
                    <span>sudah punya akun?</span>
                </div>
                
                <a href="index.php" class="btn-register">
                    <span>←</span>
                    <span>Kembali ke Login</span>
                </a>
            </div>
        </div>
    </div>
    
    <script>
        function togglePassword(id) {
            const passwordField = document.getElementById(id);
            const toggleBtn = event.target;
            
            if(passwordField.type === 'password') {
                passwordField.type = 'text';
                toggleBtn.textContent = '🙈';
            } else {
                passwordField.type = 'password';
                toggleBtn.textContent = '👁️';
            }
        }
        
        // Validate password match
        document.querySelector('.login-form').addEventListener('submit', function(e) {
            const password = document.getElementById('password').value;
            const confirm = document.getElementById('password_confirm').value;
            
            if(password !== confirm) {
                e.preventDefault();
                alert('Password dan konfirmasi password tidak sama!');
            }
        });
    </script>
</body>
</html>
