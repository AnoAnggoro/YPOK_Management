<?php
require_once '../config/database.php';

if(!isset($_SESSION['user_id'])) {
    header('Content-Type: application/json', true, 401);
    echo json_encode(['success' => false, 'message' => 'Unauthorized']);
    exit();
}

try {
    $stmt = $pdo->query("SELECT * FROM kategori_produk ORDER BY nama_kategori");
    $kategori = $stmt->fetchAll(PDO::FETCH_ASSOC);
    
    header('Content-Type: application/json');
    echo json_encode($kategori);
    
} catch (Exception $e) {
    header('Content-Type: application/json');
    echo json_encode(['error' => $e->getMessage()]);
}
?>
