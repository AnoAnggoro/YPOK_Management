<?php
require_once '../config/database.php';

if(!isset($_SESSION['user_id'])) {
    header('Location: ../index.php');
    exit();
}

$type = $_GET['type'] ?? 'msh';
$periode = $_GET['periode'] ?? 'all';
$ketua = $_GET['ketua'] ?? 'Ketua YPOK';
$admin = $_GET['admin'] ?? 'Administrator';

// Build query berdasarkan periode
$where = "1=1";
$params = [];

if($periode != 'all') {
    switch($periode) {
        case 'today':
            $where .= " AND DATE(created_at) = CURDATE()";
            break;
        case 'week':
            $where .= " AND YEARWEEK(created_at) = YEARWEEK(NOW())";
            break;
        case 'month':
            $where .= " AND YEAR(created_at) = YEAR(NOW()) AND MONTH(created_at) = MONTH(NOW())";
            break;
        case 'year':
            $where .= " AND YEAR(created_at) = YEAR(NOW())";
            break;
    }
}

// Ambil data
if($type == 'msh') {
    $stmt = $pdo->prepare("SELECT * FROM pendaftaran_msh WHERE $where ORDER BY created_at DESC");
    $stmt->execute($params);
    $data_list = $stmt->fetchAll();
    $title = 'DAFTAR PENDAFTARAN MASTER SABUK HITAM';
} else {
    $stmt = $pdo->prepare("SELECT * FROM pendaftaran_kohai WHERE $where ORDER BY created_at DESC");
    $stmt->execute($params);
    $data_list = $stmt->fetchAll();
    $title = 'DAFTAR PENDAFTARAN KOHAI';
}

$bulan = ['', 'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni', 'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'];
$now_tgl = date('d');
$now_bln = $bulan[(int)date('m')];
$now_thn = date('Y');
$now = "$now_tgl $now_bln $now_thn";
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
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 20px;
            background: #f5f5f5;
        }
        
        .container {
            max-width: 1000px;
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
        }
        
        .header p {
            margin: 5px 0;
            color: #666;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
        }
        
        th {
            background: #4a5fc1;
            color: white;
            padding: 12px 8px;
            text-align: left;
            font-size: 11px;
            font-weight: 600;
        }
        
        td {
            padding: 10px 8px;
            border-bottom: 1px solid #e0e0e0;
            font-size: 11px;
        }
        
        tr:nth-child(even) {
            background: #f9f9f9;
        }
        
        .badge {
            padding: 3px 8px;
            border-radius: 10px;
            font-size: 10px;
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
        
        .signature-line {
            border-top: 2px solid #333;
            margin-top: 80px;
            padding-top: 10px;
        }
        
        .action-buttons {
            position: fixed;
            bottom: 30px;
            right: 30px;
            display: flex;
            gap: 15px;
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
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1><?php echo $title; ?></h1>
            <p><strong>Yayasan Pendidikan Olahraga Karate</strong></p>
            <p>Periode: <?php echo ucfirst($periode == 'all' ? 'Semua Data' : $periode); ?></p>
            <p>Tanggal Cetak: <?php echo $now; ?></p>
            <p><strong>Total Data: <?php echo count($data_list); ?></strong></p>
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
                <p><strong><?php echo htmlspecialchars($ketua); ?></strong></p>
                <div class="signature-line">
                    <p>Ketua YPOK</p>
                </div>
            </div>
            <div class="signature-box">
                <p><strong><?php echo htmlspecialchars($admin); ?></strong></p>
                <div class="signature-line">
                    <p>Pembuat Laporan</p>
                </div>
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
</body>
</html>
