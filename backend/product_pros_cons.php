<?php
session_start();
// Auto-logout after 15 min inactivity
if (isset($_SESSION['admin_id'])) {
    if (isset($_SESSION['LAST_ACTIVITY']) && (time() - $_SESSION['LAST_ACTIVITY'] > 900)) {
        session_unset();
        session_destroy();
        http_response_code(403);
        echo json_encode(['error' => 'Session expired']);
        exit;
    }
    $_SESSION['LAST_ACTIVITY'] = time();
} else {
    http_response_code(403);
    echo json_encode(['error' => 'Forbidden']);
    exit;
}
header('Content-Type: application/json');
require_once __DIR__ . '/db.php';

$method = $_SERVER['REQUEST_METHOD'];

function getInput() {
    return json_decode(file_get_contents('php://input'), true);
}

switch ($method) {
    case 'GET':
        if (!isset($_GET['product_id'])) { http_response_code(400); echo json_encode(['error'=>'Missing product_id']); exit; }
        $stmt = $pdo->prepare('SELECT * FROM product_pros_cons WHERE product_id = ?');
        $stmt->execute([$_GET['product_id']]);
        echo json_encode($stmt->fetchAll());
        break;
    case 'POST':
        $data = getInput();
        $stmt = $pdo->prepare('INSERT INTO product_pros_cons (product_id, type, text) VALUES (?, ?, ?)');
        $stmt->execute([
            $data['product_id'], $data['type'], $data['text']
        ]);
        echo json_encode(['id' => $pdo->lastInsertId()]);
        break;
    case 'PUT':
        if (!isset($_GET['id'])) { http_response_code(400); echo json_encode(['error'=>'Missing id']); exit; }
        $id = $_GET['id'];
        $data = getInput();
        $stmt = $pdo->prepare('UPDATE product_pros_cons SET type=?, text=? WHERE id=?');
        $stmt->execute([
            $data['type'], $data['text'], $id
        ]);
        echo json_encode(['success'=>true]);
        break;
    case 'DELETE':
        if (!isset($_GET['id'])) { http_response_code(400); echo json_encode(['error'=>'Missing id']); exit; }
        $id = $_GET['id'];
        $stmt = $pdo->prepare('DELETE FROM product_pros_cons WHERE id=?');
        $stmt->execute([$id]);
        echo json_encode(['success'=>true]);
        break;
    default:
        http_response_code(405);
        echo json_encode(['error'=>'Method not allowed']);
} 