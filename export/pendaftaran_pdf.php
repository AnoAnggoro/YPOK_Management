<?php
require_once '../config/database.php';

if(!isset($_SESSION['user_id'])) {
    header('Location: ../index.php');
    exit();
}

$id = $_GET['id'] ?? 0;
$type = $_GET['type'] ?? '';

if(!$id || !in_array($type, ['master_sabuk_hitam', 'kohai'])) {
    die('Parameter tidak valid');
}

// Ambil data
if($type == 'master_sabuk_hitam') {
    $stmt = $pdo->prepare("SELECT * FROM pendaftaran_msh WHERE id = ?");
    $stmt->execute([$id]);
    $data = $stmt->fetch();
    $title = 'FORMULIR PENDAFTARAN MASTER SABUK HITAM';
} else {
    $stmt = $pdo->prepare("SELECT * FROM pendaftaran_kohai WHERE id = ?");
    $stmt->execute([$id]);
    $data = $stmt->fetch();
    $title = 'FORMULIR PENDAFTARAN KOHAI';
}

if(!$data) {
    die('Data tidak ditemukan');
}

// Format tanggal
$bulan = ['', 'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni', 'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'];
$tgl = date('d', strtotime($data['tanggal_lahir']));
$bln = $bulan[(int)date('m', strtotime($data['tanggal_lahir']))];
$thn = date('Y', strtotime($data['tanggal_lahir']));
$tanggal_lahir = "$tgl $bln $thn";

$created_tgl = date('d', strtotime($data['created_at']));
$created_bln = $bulan[(int)date('m', strtotime($data['created_at']))];
$created_thn = date('Y', strtotime($data['created_at']));
$created_jam = date('H:i', strtotime($data['created_at']));
$created_at = "$created_tgl $created_bln $created_thn $created_jam";

$now_tgl = date('d');
$now_bln = $bulan[(int)date('m')];
$now_thn = date('Y');
$now_jam = date('H:i:s');
$now = "$now_tgl $now_bln $now_thn $now_jam";
?>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><?php echo $title; ?></title>
    <style>
        @media print {
            body { margin: 0; }
            .no-print { display: none !important; }
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 20px;
            color: #333;
            background: #f5f5f5;
        }
        
        .container {
            max-width: 800px;
            margin: 0 auto;
            background: white;
            padding: 40px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
            border-radius: 12px;
        }
        
        .header {
            text-align: center;
            border-bottom: 4px solid #4a5fc1;
            padding-bottom: 20px;
            margin-bottom: 30px;
        }
        
        .header h1 {
            color: #4a5fc1;
            margin: 0 0 10px 0;
            font-size: 26px;
            text-transform: uppercase;
        }
        
        .header p {
            color: #666;
            margin: 5px 0;
            font-size: 14px;
        }
        
        .photo-box {
            text-align: center;
            margin: 25px 0;
            padding: 20px;
            border: 3px dashed #4a5fc1;
            border-radius: 10px;
            background: #f8f9ff;
        }
        
        .photo-box img {
            max-width: 200px;
            max-height: 250px;
            border: 4px solid #4a5fc1;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
        
        .photo-box p {
            margin: 15px 0 0 0;
            color: #666;
            font-weight: 600;
        }
        
        .section {
            margin-bottom: 25px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            padding: 20px;
            background: #fafafa;
            page-break-inside: avoid;
        }
        
        .section-title {
            color: #4a5fc1;
            font-size: 18px;
            font-weight: bold;
            margin-bottom: 18px;
            border-bottom: 3px solid #4a5fc1;
            padding-bottom: 8px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .field {
            margin: 12px 0;
            display: flex;
            padding: 10px 0;
            border-bottom: 1px dotted #ddd;
        }
        
        .field:last-child {
            border-bottom: none;
        }
        
        .field-label {
            width: 220px;
            font-weight: 700;
            color: #555;
            font-size: 14px;
        }
        
        .field-value {
            flex: 1;
            color: #333;
            font-size: 14px;
            line-height: 1.6;
        }
        
        .status-badge {
            display: inline-block;
            padding: 6px 16px;
            border-radius: 20px;
            font-weight: bold;
            font-size: 13px;
        }
        
        .status-pending {
            background: #fff3cd;
            color: #856404;
            border: 2px solid #ffd966;
        }
        
        .status-aktif {
            background: #d4edda;
            color: #155724;
            border: 2px solid #95d5b2;
        }
        
        .footer {
            margin-top: 50px;
            padding-top: 20px;
            border-top: 3px solid #e0e0e0;
            text-align: center;
            color: #666;
            font-size: 12px;
        }
        
        /* Action Buttons */
        .action-buttons {
            position: fixed;
            bottom: 30px;
            right: 30px;
            display: flex;
            gap: 15px;
            z-index: 1000;
        }
        
        .action-btn {
            padding: 15px 30px;
            border: none;
            border-radius: 50px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            box-shadow: 0 6px 20px rgba(0,0,0,0.15);
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .action-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.2);
        }
        
        .btn-print {
            background: linear-gradient(135deg, #4a5fc1 0%, #6875d8 100%);
            color: white;
        }
        
        .btn-print:hover {
            box-shadow: 0 8px 25px rgba(74, 95, 193, 0.5);
        }
        
        .btn-cancel {
            background: linear-gradient(135deg, #dc3545 0%, #c82333 100%);
            color: white;
        }
        
        .btn-cancel:hover {
            box-shadow: 0 8px 25px rgba(220, 53, 69, 0.5);
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1><?php echo $title; ?></h1>
            <p><strong>Yayasan Pendidikan Olahraga Karate</strong></p>
            <p>Dicetak pada: <?php echo $now; ?></p>
        </div>
        
        <!-- Foto -->
        <?php if(!empty($data['foto'])): ?>
        <div class="photo-box">
            <img src="<?php echo '../' . $data['foto']; ?>" alt="Foto">
            <p>Foto <?php echo $type == 'master_sabuk_hitam' ? 'Master Sabuk Hitam' : 'Kohai'; ?></p>
        </div>
        <?php endif; ?>
        
        <!-- Data Pribadi -->
        <div class="section">
            <div class="section-title">
                <span>📋</span> Data Pribadi
            </div>
            
            <div class="field">
                <div class="field-label">Nomor <?php echo $type == 'master_sabuk_hitam' ? 'MSH' : 'Kohai'; ?>:</div>
                <div class="field-value"><strong><?php echo htmlspecialchars($type == 'master_sabuk_hitam' ? $data['no_msh'] : $data['kode_kohai']); ?></strong></div>
            </div>
            
            <div class="field">
                <div class="field-label">Nama Lengkap:</div>
                <div class="field-value"><strong><?php echo htmlspecialchars($data['nama']); ?></strong></div>
            </div>
            
            <div class="field">
                <div class="field-label">Tempat, Tanggal Lahir:</div>
                <div class="field-value"><?php echo htmlspecialchars($data['tempat_lahir']) . ', ' . $tanggal_lahir; ?></div>
            </div>
            
            <div class="field">
                <div class="field-label">Jenis Kelamin:</div>
                <div class="field-value"><?php echo $data['jenis_kelamin'] == 'L' ? 'Laki-laki' : 'Perempuan'; ?></div>
            </div>
            
            <?php if($type == 'master_sabuk_hitam'): ?>
            <div class="field">
                <div class="field-label">Tingkat Dan:</div>
                <div class="field-value"><strong style="color: #4a5fc1;"><?php echo htmlspecialchars($data['tingkat_dan']); ?></strong></div>
            </div>
            
            <div class="field">
                <div class="field-label">Dojo/Cabang:</div>
                <div class="field-value"><?php echo htmlspecialchars($data['dojo_cabang']); ?></div>
            </div>
            <?php endif; ?>
        </div>
        
        <!-- Kontak -->
        <div class="section">
            <div class="section-title">
                <span>📞</span> Informasi Kontak
            </div>
            
            <div class="field">
                <div class="field-label">No. Telepon:</div>
                <div class="field-value"><?php echo htmlspecialchars($data['no_telp']); ?></div>
            </div>
            
            <?php if(!empty($data['email'])): ?>
            <div class="field">
                <div class="field-label">Email:</div>
                <div class="field-value"><?php echo htmlspecialchars($data['email']); ?></div>
            </div>
            <?php endif; ?>
            
            <div class="field">
                <div class="field-label">Alamat:</div>
                <div class="field-value"><?php echo nl2br(htmlspecialchars($data['alamat'])); ?></div>
            </div>
        </div>
        
        <?php if($type == 'kohai'): ?>
        <!-- Data Wali -->
        <div class="section">
            <div class="section-title">
                <span>👨‍👩‍👧</span> Data Wali/Orang Tua
            </div>
            
            <div class="field">
                <div class="field-label">Nama Wali:</div>
                <div class="field-value"><strong><?php echo htmlspecialchars($data['nama_wali']); ?></strong></div>
            </div>
            
            <div class="field">
                <div class="field-label">No. Telepon Wali:</div>
                <div class="field-value"><?php echo htmlspecialchars($data['no_telp_wali']); ?></div>
            </div>
        </div>
        <?php endif; ?>
        
        <!-- Status Pendaftaran -->
        <div class="section">
            <div class="section-title">
                <span>✅</span> Status Pendaftaran
            </div>
            
            <div class="field">
                <div class="field-label">Status:</div>
                <div class="field-value">
                    <span class="status-badge status-<?php echo strtolower($data['status']); ?>">
                        <?php echo $data['status']; ?>
                    </span>
                </div>
            </div>
            
            <div class="field">
                <div class="field-label">Tanggal Pendaftaran:</div>
                <div class="field-value"><?php echo $created_at; ?></div>
            </div>
        </div>
        
        <div class="footer">
            <p><strong>Dokumen ini dicetak secara otomatis dari Sistem Manajemen YPOK</strong></p>
            <p>&copy; <?php echo date('Y'); ?> Yayasan Pendidikan Olahraga Karate</p>
        </div>
    </div>
    
    <!-- Action Buttons -->
    <div class="action-buttons no-print">
        <button class="action-btn btn-print" onclick="handlePrint()">
            <span>🖨️</span>
            <span>Print / Simpan PDF</span>
        </button>
        <button class="action-btn btn-cancel" onclick="handleCancel()">
            <span>✖</span>
            <span>Cancel</span>
        </button>
    </div>
    
    <script>
        function handlePrint() {
            window.print();
        }
        
        function handleCancel() {
            window.close();
            // Jika window.close() tidak bekerja (tab dibuka langsung), redirect kembali
            setTimeout(function() {
                window.history.back();
            }, 100);
        }
        
        // Shortcut keyboard
        document.addEventListener('keydown', function(e) {
            // Ctrl+P untuk print
            if ((e.ctrlKey || e.metaKey) && e.key === 'p') {
                e.preventDefault();
                handlePrint();
            }
            // ESC untuk cancel
            if (e.key === 'Escape') {
                handleCancel();
            }
        });
    </script>
</body>
</html>
