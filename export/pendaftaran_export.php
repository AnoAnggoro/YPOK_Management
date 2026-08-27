<?php
require_once '../config/database.php';

if(!isset($_SESSION['user_id'])) {
    header('Location: ../index.php');
    exit();
}

$type = $_GET['type'] ?? 'msh';
$periode = $_GET['periode'] ?? 'month';
$format = $_GET['format'] ?? 'pdf';
$ketua = $_GET['ketua'] ?? 'Ketua YPOK';
$admin = $_GET['admin'] ?? 'Administrator';
$start_date = $_GET['start_date'] ?? '';
$end_date = $_GET['end_date'] ?? '';

// Build query berdasarkan periode
$where = "1=1";
$params = [];

if($periode == 'month') {
    // Bulan Ini
    $where .= " AND YEAR(created_at) = YEAR(NOW()) AND MONTH(created_at) = MONTH(NOW())";
    $periode_text = 'Bulan Ini (' . date('F Y') . ')';
} elseif($periode == 'last_month') {
    // Bulan Lalu
    $where .= " AND YEAR(created_at) = YEAR(DATE_SUB(NOW(), INTERVAL 1 MONTH)) AND MONTH(created_at) = MONTH(DATE_SUB(NOW(), INTERVAL 1 MONTH))";
    $bulan_indo = ['', 'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni', 'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'];
    $last_month_date = date('n-Y', strtotime('-1 month'));
    list($bulan_num, $tahun) = explode('-', $last_month_date);
    $periode_text = 'Bulan Lalu (' . $bulan_indo[(int)$bulan_num] . ' ' . $tahun . ')';
} elseif($periode == 'custom' && $start_date && $end_date) {
    // Custom Range
    $where .= " AND DATE(created_at) BETWEEN ? AND ?";
    $params = [$start_date, $end_date];
    $periode_text = 'Periode ' . date('d/m/Y', strtotime($start_date)) . ' - ' . date('d/m/Y', strtotime($end_date));
} else {
    $periode_text = 'Semua Data';
}

// Ambil data
if($type == 'msh') {
    $stmt = $pdo->prepare("SELECT * FROM pendaftaran_msh WHERE $where ORDER BY created_at DESC");
    $stmt->execute($params);
    $data_list = $stmt->fetchAll();
    $title = 'LAPORAN PENDAFTARAN MASTER SABUK HITAM';
    $subtitle = 'Master Sabuk Hitam (MSH)';
} else {
    $stmt = $pdo->prepare("SELECT * FROM pendaftaran_kohai WHERE $where ORDER BY created_at DESC");
    $stmt->execute($params);
    $data_list = $stmt->fetchAll();
    $title = 'LAPORAN PENDAFTARAN KOHAI';
    $subtitle = 'Kohai';
}

// Format tanggal Indonesia
$bulan = ['', 'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni', 'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'];
$now_tgl = date('d');
$now_bln = $bulan[(int)date('m')];
$now_thn = date('Y');
$now = "$now_tgl $now_bln $now_thn";

// Jika format Excel
if($format == 'excel') {
    header('Content-Type: application/vnd.ms-excel');
    header('Content-Disposition: attachment; filename="Laporan_Pendaftaran_' . strtoupper($type) . '_' . date('Y-m-d') . '.xls"');
    
    echo "<table border='1'>";
    echo "<tr><th colspan='" . ($type == 'msh' ? '10' : '9') . "' style='text-align:center; font-size:16px; font-weight:bold;'>$title</th></tr>";
    echo "<tr><th colspan='" . ($type == 'msh' ? '10' : '9') . "' style='text-align:center;'>$periode_text</th></tr>";
    echo "<tr><th colspan='" . ($type == 'msh' ? '10' : '9') . "' style='text-align:center;'>Tanggal: $now</th></tr>";
    echo "<tr><th colspan='" . ($type == 'msh' ? '10' : '9') . "'></th></tr>";
    
    echo "<tr style='background:#4a5fc1; color:white; font-weight:bold;'>";
    echo "<th>No</th>";
    echo "<th>" . ($type == 'msh' ? 'No MSH' : 'No Kohai') . "</th>";
    echo "<th>Nama Lengkap</th>";
    echo "<th>Tempat Lahir</th>";
    echo "<th>Tanggal Lahir</th>";
    if($type == 'msh') {
        echo "<th>Tingkat Dan</th>";
        echo "<th>Dojo/Cabang</th>";
    } else {
        echo "<th>Nama Wali</th>";
    }
    echo "<th>No. Telp</th>";
    echo "<th>Status</th>";
    echo "<th>Tgl Daftar</th>";
    echo "</tr>";
    
    $no = 1;
    foreach($data_list as $data) {
        echo "<tr>";
        echo "<td>$no</td>";
        echo "<td>" . htmlspecialchars($type == 'msh' ? $data['no_msh'] : $data['kode_kohai']) . "</td>";
        echo "<td>" . htmlspecialchars($data['nama']) . "</td>";
        echo "<td>" . htmlspecialchars($data['tempat_lahir']) . "</td>";
        echo "<td>" . date('d/m/Y', strtotime($data['tanggal_lahir'])) . "</td>";
        if($type == 'msh') {
            echo "<td>" . htmlspecialchars($data['tingkat_dan']) . "</td>";
            echo "<td>" . htmlspecialchars($data['dojo_cabang']) . "</td>";
        } else {
            echo "<td>" . htmlspecialchars($data['nama_wali'] ?? '-') . "</td>";
        }
        echo "<td>" . htmlspecialchars($data['no_telp']) . "</td>";
        echo "<td>" . $data['status'] . "</td>";
        echo "<td>" . date('d/m/Y', strtotime($data['created_at'])) . "</td>";
        echo "</tr>";
        $no++;
    }
    
    echo "</table>";
    exit();
}

// Format PDF (HTML Preview untuk Print)
?>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><?php echo $title; ?></title>
    <style>
        @media print {
            body { margin: 0; padding: 15mm; }
            .no-print { display: none !important; }
            @page { size: A4 landscape; margin: 15mm; }
        }
        
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 20px;
            background: #f5f5f5;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            padding: 40px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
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
            font-size: 24px;
            font-weight: bold;
        }
        
        .header-info {
            margin: 10px 0;
            color: #666;
            font-size: 14px;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
            font-size: 12px;
        }
        
        th {
            background: #4a5fc1;
            color: white;
            padding: 12px 8px;
            text-align: left;
            font-weight: 600;
            border: 1px solid #3a4fb1;
        }
        
        td {
            padding: 10px 8px;
            border: 1px solid #ddd;
        }
        
        tr:nth-child(even) {
            background: #f9f9f9;
        }
        
        .badge {
            padding: 4px 10px;
            border-radius: 12px;
            font-size: 11px;
            font-weight: bold;
            display: inline-block;
        }
        
        .badge-pending { background: #fff3cd; color: #856404; }
        .badge-aktif { background: #d4edda; color: #155724; }
        
        .signatures {
            display: flex;
            justify-content: space-between;
            margin-top: 60px;
            padding: 0 40px;
        }
        
        .signature-box {
            text-align: center;
            width: 200px;
        }
        
        .signature-name {
            font-weight: bold;
            margin-bottom: 5px;
        }
        
        .signature-line {
            border-top: 2px solid #333;
            margin-top: 80px;
            padding-top: 10px;
            font-size: 12px;
        }
        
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
        
        .btn-print {
            background: linear-gradient(135deg, #4a5fc1 0%, #6875d8 100%);
            color: white;
        }
        
        .btn-cancel {
            background: linear-gradient(135deg, #dc3545 0%, #c82333 100%);
            color: white;
        }
        
        .action-btn:hover {
            transform: translateY(-3px);
        }
        
        .summary-stats {
            display: flex;
            gap: 20px;
            margin: 20px 0;
            justify-content: center;
        }
        
        .stat-box {
            background: linear-gradient(135deg, #4a5fc1 0%, #6875d8 100%);
            color: white;
            padding: 15px 30px;
            border-radius: 10px;
            text-align: center;
        }
        
        .stat-number {
            font-size: 32px;
            font-weight: bold;
            margin-bottom: 5px;
        }
        
        .stat-label {
            font-size: 14px;
            opacity: 0.9;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1><?php echo $title; ?></h1>
            <div class="header-info">
                <strong>Yayasan Pendidikan Olahraga Karate (YPOK)</strong><br>
                <?php echo $periode_text; ?> | Tanggal Cetak: <?php echo $now; ?>
            </div>
        </div>
        
        <div class="summary-stats no-print">
            <div class="stat-box">
                <div class="stat-number"><?php echo count($data_list); ?></div>
                <div class="stat-label">Total Data</div>
            </div>
            <div class="stat-box">
                <div class="stat-number"><?php echo count(array_filter($data_list, fn($d) => $d['status'] == 'Pending')); ?></div>
                <div class="stat-label">Pending</div>
            </div>
            <div class="stat-box">
                <div class="stat-number"><?php echo count(array_filter($data_list, fn($d) => $d['status'] == 'Aktif')); ?></div>
                <div class="stat-label">Aktif</div>
            </div>
        </div>
        
        <table>
            <thead>
                <tr>
                    <th>No</th>
                    <th><?php echo $type == 'msh' ? 'No MSH' : 'No Kohai'; ?></th>
                    <th>Nama Lengkap</th>
                    <th>Tempat Lahir</th>
                    <th>Tanggal Lahir</th>
                    <?php if($type == 'msh'): ?>
                    <th>Tingkat Dan</th>
                    <th>Dojo/Cabang</th>
                    <?php else: ?>
                    <th>Nama Wali</th>
                    <?php endif; ?>
                    <th>No. Telp</th>
                    <th>Status</th>
                    <th>Tgl Daftar</th>
                </tr>
            </thead>
            <tbody>
                <?php if(count($data_list) > 0): ?>
                    <?php $no = 1; foreach($data_list as $data): ?>
                    <tr>
                        <td><?php echo $no++; ?></td>
                        <td><?php echo htmlspecialchars($type == 'msh' ? $data['no_msh'] : $data['kode_kohai']); ?></td>
                        <td><?php echo htmlspecialchars($data['nama']); ?></td>
                        <td><?php echo htmlspecialchars($data['tempat_lahir']); ?></td>
                        <td><?php echo date('d/m/Y', strtotime($data['tanggal_lahir'])); ?></td>
                        <?php if($type == 'msh'): ?>
                        <td><?php echo htmlspecialchars($data['tingkat_dan']); ?></td>
                        <td><?php echo htmlspecialchars($data['dojo_cabang']); ?></td>
                        <?php else: ?>
                        <td><?php echo htmlspecialchars($data['nama_wali'] ?? '-'); ?></td>
                        <?php endif; ?>
                        <td><?php echo htmlspecialchars($data['no_telp']); ?></td>
                        <td>
                            <span class="badge badge-<?php echo strtolower($data['status']); ?>">
                                <?php echo $data['status']; ?>
                            </span>
                        </td>
                        <td><?php echo date('d/m/Y', strtotime($data['created_at'])); ?></td>
                    </tr>
                    <?php endforeach; ?>
                <?php else: ?>
                    <tr>
                        <td colspan="<?php echo $type == 'msh' ? '10' : '9'; ?>" style="text-align: center; padding: 30px;">
                            Tidak ada data untuk periode yang dipilih
                        </td>
                    </tr>
                <?php endif; ?>
            </tbody>
        </table>
        
        <div class="signatures">
            <div class="signature-box">
                <div class="signature-name"><?php echo htmlspecialchars($ketua); ?></div>
                <div class="signature-line">Ketua YPOK</div>
            </div>
            <div class="signature-box">
                <div class="signature-name"><?php echo htmlspecialchars($admin); ?></div>
                <div class="signature-line">Pembuat Laporan</div>
            </div>
        </div>
    </div>
    
    <div class="action-buttons no-print">
        <button class="action-btn btn-print" onclick="window.print()">
            <span>🖨️</span>
            <span>Print / Simpan PDF</span>
        </button>
        <button class="action-btn btn-cancel" onclick="window.close()">
            <span>✖</span>
            <span>Close</span>
        </button>
    </div>
    
    <script>
        document.addEventListener('keydown', function(e) {
            if ((e.ctrlKey || e.metaKey) && e.key === 'p') {
                e.preventDefault();
                window.print();
            }
            if (e.key === 'Escape') {
                window.close();
            }
        });
    </script>
</body>
</html>
