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
        if (!isset($_GET['post_id'])) { http_response_code(400); echo json_encode(['error'=>'Missing post_id']); exit; }
        $stmt = $pdo->prepare('SELECT * FROM products WHERE post_id = ?');
        $stmt->execute([$_GET['post_id']]);
        echo json_encode($stmt->fetchAll());
        break;
    case 'POST':
        $data = getInput();
        $stmt = $pdo->prepare('INSERT INTO products (post_id, name, image, description, price, rating, buyLink) VALUES (?, ?, ?, ?, ?, ?, ?)');
        $stmt->execute([
            $data['post_id'], $data['name'], $data['image'], $data['description'], $data['price'], $data['rating'], $data['buyLink']
        ]);
        echo json_encode(['id' => $pdo->lastInsertId()]);
        break;
    case 'PUT':
        if (!isset($_GET['id'])) { http_response_code(400); echo json_encode(['error'=>'Missing id']); exit; }
        $id = $_GET['id'];
        $data = getInput();
        $stmt = $pdo->prepare('UPDATE products SET name=?, image=?, description=?, price=?, rating=?, buyLink=? WHERE id=?');
        $stmt->execute([
            $data['name'], $data['image'], $data['description'], $data['price'], $data['rating'], $data['buyLink'], $id
        ]);
        echo json_encode(['success'=>true]);
        break;
    case 'DELETE':
        if (!isset($_GET['id'])) { http_response_code(400); echo json_encode(['error'=>'Missing id']); exit; }
        $id = $_GET['id'];
        $stmt = $pdo->prepare('DELETE FROM products WHERE id=?');
        $stmt->execute([$id]);
        echo json_encode(['success'=>true]);
        break;
    default:
        http_response_code(405);
        echo json_encode(['error'=>'Method not allowed']);
} 