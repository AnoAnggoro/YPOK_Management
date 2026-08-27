<div class="sidebar">
    <div class="sidebar-brand">
        <div class="logo"><img src="assets/icons/logo-ypok-192.png" alt="Logo YPOK"></div>
        <h2>YPOK</h2>
    </div>
    
    <ul class="sidebar-menu">
        <li>
            <a href="dashboard.php" <?php echo basename($_SERVER['PHP_SELF']) == 'dashboard.php' ? 'class="active"' : ''; ?>>
                <span class="icon">📊</span>
                <span>Dashboard</span>
            </a>
        </li>
        
        <div class="menu-section">MASTER DATA</div>
        
        <li>
            <a href="msh.php" <?php echo basename($_SERVER['PHP_SELF']) == 'msh.php' ? 'class="active"' : ''; ?>>
                <span class="icon">🥋</span>
                <span>Data MSH</span>
            </a>
        </li>
        
        <li>
            <a href="kohai.php" <?php echo basename($_SERVER['PHP_SELF']) == 'kohai.php' ? 'class="active"' : ''; ?>>
                <span class="icon">👥</span>
                <span>Data Kohai</span>
            </a>
        </li>
        
        <li>
            <a href="lokasi.php" <?php echo basename($_SERVER['PHP_SELF']) == 'lokasi.php' ? 'class="active"' : ''; ?>>
                <span class="icon">📍</span>
                <span>Lokasi</span>
            </a>
        </li>
        
        <li>
            <a href="pembayaran.php" <?php echo basename($_SERVER['PHP_SELF']) == 'pembayaran.php' ? 'class="active"' : ''; ?>>
                <span class="icon">💳</span>
                <span>Pembayaran</span>
            </a>
        </li>
        
        <li>
            <a href="legalitas.php" <?php echo basename($_SERVER['PHP_SELF']) == 'legalitas.php' ? 'class="active"' : ''; ?>>
                <span class="icon">📄</span>
                <span>Legalitas</span>
            </a>
        </li>
        
        <li>
            <a href="pendaftaran.php" <?php echo basename($_SERVER['PHP_SELF']) == 'pendaftaran.php' ? 'class="active"' : ''; ?>>
                <span class="icon">📝</span>
                <span>Pendaftaran</span>
            </a>
        </li>
        
        <li>
            <a href="toko.php" <?php echo basename($_SERVER['PHP_SELF']) == 'toko.php' ? 'class="active"' : ''; ?>>
                <span class="icon">🛒</span>
                <span>Toko</span>
            </a>
        </li>
        
        <div class="menu-section">LAPORAN</div>
        
        <li>
            <a href="laporan_kegiatan.php" <?php echo basename($_SERVER['PHP_SELF']) == 'laporan_kegiatan.php' ? 'class="active"' : ''; ?>>
                <span class="icon">📋</span>
                <span>Laporan Kegiatan</span>
            </a>
        </li>
        
        <li>
            <a href="laporan_keuangan.php" <?php echo basename($_SERVER['PHP_SELF']) == 'laporan_keuangan.php' ? 'class="active"' : ''; ?>>
                <span class="icon">📊</span>
                <span>Laporan Keuangan</span>
            </a>
        </li>
    </ul>
    
    <div class="sidebar-footer">
        <button onclick="confirmLogout()" class="btn-logout" title="Logout">
            <svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor"
                 stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/>
                <polyline points="16 17 21 12 16 7"/>
                <line x1="21" y1="12" x2="9" y2="12"/>
            </svg>
            <span>Logout</span>
        </button>
    </div>
</div>

<div class="sidebar-overlay" id="sidebarOverlay"></div>
<button class="hamburger-btn" id="hamburgerBtn" aria-label="Toggle menu">&#9776;</button>

<script>
function confirmLogout() {
    if(confirm('Apakah Anda yakin ingin logout?')) {
        window.location.href = 'actions/logout.php';
    }
}

(function () {
    const sidebar  = document.querySelector('.sidebar');
    const overlay  = document.getElementById('sidebarOverlay');
    const hamburger = document.getElementById('hamburgerBtn');

    function openSidebar() {
        sidebar.classList.add('sidebar-open');
        overlay.classList.add('active');
        hamburger.innerHTML = '&#10005;';
    }

    function closeSidebar() {
        sidebar.classList.remove('sidebar-open');
        overlay.classList.remove('active');
        hamburger.innerHTML = '&#9776;';
    }

    hamburger.addEventListener('click', function () {
        sidebar.classList.contains('sidebar-open') ? closeSidebar() : openSidebar();
    });

    overlay.addEventListener('click', closeSidebar);

    // Tutup sidebar otomatis saat pindah halaman (link diklik)
    document.querySelectorAll('.sidebar-menu a').forEach(function (link) {
        link.addEventListener('click', closeSidebar);
    });
})();
</script>
