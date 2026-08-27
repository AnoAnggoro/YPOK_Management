<?php
require_once '../config/database.php';

if(!isset($_SESSION['user_id'])) {
    header('Location: ../index.php');
    exit();
}

// Handle GET request untuk mengambil data
if(isset($_GET['action']) && $_GET['action'] == 'get' && isset($_GET['id'])) {
    try {
        $id = $_GET['id'];
        $stmt = $pdo->prepare("SELECT p.* FROM pembayaran p WHERE p.id = ?");
        $stmt->execute([$id]);
        $data = $stmt->fetch(PDO::FETCH_ASSOC);

        if($data) {
            header('Content-Type: application/json');
            echo json_encode($data);
        } else {
            header('Content-Type: application/json');
            echo json_encode(['error' => 'Data tidak ditemukan']);
        }
        exit();
    } catch(PDOException $e) {
        header('Content-Type: application/json');
        echo json_encode(['error' => $e->getMessage()]);
        exit();
    }
}

// Handle POST request
if($_SERVER['REQUEST_METHOD'] == 'POST') {
    $action = $_POST['action'];
    
    try {
        if($action == 'tambah') {
            // Siapkan data untuk insert
            $nama_kohai = $_POST['nama_kohai'];
            $total_tagihan = isset($_POST['total_tagihan']) && $_POST['total_tagihan'] !== '' ? $_POST['total_tagihan'] : null;
            $nominal_dibayar = isset($_POST['nominal_dibayar']) && $_POST['nominal_dibayar'] !== '' ? $_POST['nominal_dibayar'] : null;
            $sisa = isset($_POST['sisa']) && $_POST['sisa'] !== '' ? $_POST['sisa'] : null;

            $stmt = $pdo->prepare("INSERT INTO pembayaran (tanggal, kategori, nama_kohai, keterangan, jumlah, total_tagihan, nominal_dibayar, sisa, metode_pembayaran, status, created_at)
                                  VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW())");

            $stmt->execute([
                $_POST['tanggal'],
                $_POST['kategori'],
                $nama_kohai,
                $_POST['keterangan'],
                $_POST['jumlah'],
                $total_tagihan,
                $nominal_dibayar,
                $sisa,
                $_POST['metode_pembayaran'],
                $_POST['status']
            ]);

            header('Location: ../pembayaran.php?success=1&msg=' . urlencode('Data pembayaran berhasil ditambahkan'));
            exit();

        } elseif($action == 'edit') {
            // Siapkan data untuk update
            $nama_kohai = $_POST['nama_kohai'];
            $total_tagihan = isset($_POST['total_tagihan']) && $_POST['total_tagihan'] !== '' ? $_POST['total_tagihan'] : null;
            $nominal_dibayar = isset($_POST['nominal_dibayar']) && $_POST['nominal_dibayar'] !== '' ? $_POST['nominal_dibayar'] : null;
            $sisa = isset($_POST['sisa']) && $_POST['sisa'] !== '' ? $_POST['sisa'] : null;

            $stmt = $pdo->prepare("UPDATE pembayaran SET
                                  tanggal = ?,
                                  kategori = ?,
                                  nama_kohai = ?,
                                  keterangan = ?,
                                  jumlah = ?,
                                  total_tagihan = ?,
                                  nominal_dibayar = ?,
                                  sisa = ?,
                                  metode_pembayaran = ?,
                                  status = ?
                                  WHERE id = ?");

            $stmt->execute([
                $_POST['tanggal'],
                $_POST['kategori'],
                $nama_kohai,
                $_POST['keterangan'],
                $_POST['jumlah'],
                $total_tagihan,
                $nominal_dibayar,
                $sisa,
                $_POST['metode_pembayaran'],
                $_POST['status'],
                $_POST['id']
            ]);

            header('Location: ../pembayaran.php?updated=1&msg=' . urlencode('Data pembayaran berhasil diupdate'));
            exit();

        } elseif($action == 'hapus') {
            $stmt = $pdo->prepare("DELETE FROM pembayaran WHERE id = ?");
            $stmt->execute([$_POST['id']]);

            header('Location: ../pembayaran.php?deleted=1&msg=' . urlencode('Data pembayaran berhasil dihapus'));
            exit();
        }

    } catch(PDOException $e) {
        header('Location: ../pembayaran.php?error=1&msg=' . urlencode('Terjadi kesalahan: ' . $e->getMessage()));
        exit();
    }
}

header('Location: ../pembayaran.php');
exit();
?>
