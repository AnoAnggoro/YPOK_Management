<?php
require_once 'config/database.php';

if(!isset($_SESSION['user_id'])) {
    header('Location: index.php');
    exit();
}

if($_SERVER['REQUEST_METHOD'] == 'POST') {
    try {
        // Get form data
        $id = $_POST['id'];
        $nama_kegiatan = trim($_POST['nama_kegiatan']);
        $kategori = trim($_POST['kategori']);
        $tanggal_kegiatan = $_POST['tanggal_kegiatan'];
        $lokasi = trim($_POST['lokasi']);
        $alamat = isset($_POST['alamat']) ? trim($_POST['alamat']) : '';
        $pic = trim($_POST['pic']);
        $status_form = $_POST['status'];
        $deskripsi = isset($_POST['deskripsi']) ? trim($_POST['deskripsi']) : '';
        
        // Map status dari form ke database ENUM
        $status_map = [
            'Selesai' => 'selesai',
            'Berlangsung' => 'berlangsung',
            'Dijadwalkan' => 'dijadwalkan'
        ];
        $status = $status_map[$status_form] ?? 'dijadwalkan';
        
        // Check if lokasi exists, if not create it
        $stmt = $pdo->prepare("SELECT id FROM lokasi WHERE nama_lokasi = ?");
        $stmt->execute([$lokasi]);
        $lokasi_data = $stmt->fetch();
        
        if (!$lokasi_data) {
            $stmt = $pdo->prepare("INSERT INTO lokasi (nama_lokasi) VALUES (?)");
            $stmt->execute([$lokasi]);
            $lokasi_id = $pdo->lastInsertId();
        } else {
            $lokasi_id = $lokasi_data['id'];
        }
        
        // Prepare peserta text
        $peserta_text = "";
        $jumlah_peserta_total = 0;
        
        // Add MSH participants
        if (!empty($_POST['peserta_msh'])) {
            $msh_count = 0;
            $msh_names = [];
            foreach ($_POST['peserta_msh'] as $msh_id) {
                if (!empty($msh_id)) {
                    $stmt = $pdo->prepare("SELECT nama, no_msh FROM master_sabuk_hitam WHERE id = ?");
                    $stmt->execute([$msh_id]);
                    $msh = $stmt->fetch();
                    if ($msh) {
                        $msh_names[] = "{$msh['nama']} ({$msh['no_msh']})";
                        $msh_count++;
                    }
                }
            }
            if ($msh_count > 0) {
                $peserta_text .= "MSH [$msh_count orang]:\n";
                foreach ($msh_names as $name) {
                    $peserta_text .= "- $name\n";
                }
                $jumlah_peserta_total += $msh_count;
            }
        }
        
        // Add Pelatih participants
        if (!empty($_POST['peserta_pelatih'])) {
            $pelatih_count = 0;
            $pelatih_names = [];
            foreach ($_POST['peserta_pelatih'] as $kohai_id) {
                if (!empty($kohai_id)) {
                    $stmt = $pdo->prepare("SELECT nama, kode_kohai FROM kohai WHERE id = ?");
                    $stmt->execute([$kohai_id]);
                    $kohai = $stmt->fetch();
                    if ($kohai) {
                        $pelatih_names[] = "{$kohai['nama']} ({$kohai['kode_kohai']})";
                        $pelatih_count++;
                    }
                }
            }
            if ($pelatih_count > 0) {
                if (!empty($peserta_text)) $peserta_text .= "\n";
                $peserta_text .= "Pelatih [$pelatih_count orang]:\n";
                foreach ($pelatih_names as $name) {
                    $peserta_text .= "- $name\n";
                }
                $jumlah_peserta_total += $pelatih_count;
            }
        }
        
        // If no specific participants, use general count
        if (empty($peserta_text) && !empty($_POST['jumlah_peserta'])) {
            $jumlah_peserta_total = (int)$_POST['jumlah_peserta'];
            $peserta_text = "Total peserta: $jumlah_peserta_total orang";
        }
        
        // Update kegiatan
        $stmt = $pdo->prepare("UPDATE kegiatan SET 
            nama_kegiatan = ?, 
            jenis_kegiatan = ?, 
            tanggal_kegiatan = ?, 
            lokasi_id = ?,
            alamat = ?,
            pic = ?,
            peserta = ?,
            keterangan = ?,
            status = ?
            WHERE id = ?");
        
        $result = $stmt->execute([
            $nama_kegiatan,
            $kategori,
            $tanggal_kegiatan,
            $lokasi_id,
            $alamat,
            $pic,
            $peserta_text,
            $deskripsi,
            $status,
            $id
        ]);
        
        if (!$result) {
            throw new Exception("Gagal mengupdate data kegiatan");
        }
        
        header('Location: laporan_kegiatan.php?updated=1');
        exit();
        
    } catch(PDOException $e) {
        error_log("Error updating kegiatan: " . $e->getMessage());
        header('Location: kegiatan_edit.php?id=' . $_POST['id'] . '&error=' . urlencode($e->getMessage()));
        exit();
    } catch(Exception $e) {
        error_log("Error: " . $e->getMessage());
        header('Location: kegiatan_edit.php?id=' . $_POST['id'] . '&error=' . urlencode($e->getMessage()));
        exit();
    }
} else {
    header('Location: laporan_kegiatan.php');
    exit();
}
?>
