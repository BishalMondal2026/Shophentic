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

// Helper: get input data
function getInput() {
    return json_decode(file_get_contents('php://input'), true);
}

$method = $_SERVER['REQUEST_METHOD'];

switch ($method) {
    case 'GET':
        // List all posts
        $stmt = $pdo->query('SELECT * FROM posts ORDER BY id DESC');
        $posts = $stmt->fetchAll();
        echo json_encode($posts);
        break;
    case 'POST':
        // Add new post
        $data = getInput();
        $stmt = $pdo->prepare('INSERT INTO posts (title, category, excerpt, content, status, created_at) VALUES (?, ?, ?, ?, ?, NOW())');
        $stmt->execute([
            $data['title'],
            $data['category'],
            $data['excerpt'],
            $data['content'],
            $data['status']
        ]);
        $id = $pdo->lastInsertId();
        echo json_encode(['id' => $id]);
        break;
    case 'PUT':
        // Update post
        if (!isset($_GET['id'])) { http_response_code(400); echo json_encode(['error'=>'Missing id']); exit; }
        $id = $_GET['id'];
        $data = getInput();
        $stmt = $pdo->prepare('UPDATE posts SET title=?, category=?, excerpt=?, content=?, status=? WHERE id=?');
        $stmt->execute([
            $data['title'],
            $data['category'],
            $data['excerpt'],
            $data['content'],
            $data['status'],
            $id
        ]);
        echo json_encode(['success'=>true]);
        break;
    case 'DELETE':
        // Delete post
        if (!isset($_GET['id'])) { http_response_code(400); echo json_encode(['error'=>'Missing id']); exit; }
        $id = $_GET['id'];
        $stmt = $pdo->prepare('DELETE FROM posts WHERE id=?');
        $stmt->execute([$id]);
        echo json_encode(['success'=>true]);
        break;
    default:
        http_response_code(405);
        echo json_encode(['error'=>'Method not allowed']);
} 