<?php
header('Content-Type: application/json');
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit;
}

require_once __DIR__ . '/db.php';

$method = $_SERVER['REQUEST_METHOD'];

if ($method === 'GET') {
    try {
        // Get published posts only
        $stmt = $pdo->prepare('SELECT id, title, excerpt, category, status, created_at FROM posts WHERE status = "published" ORDER BY created_at DESC');
        $stmt->execute();
        $posts = $stmt->fetchAll();
        
        // Format posts for frontend
        $formattedPosts = array_map(function($post) {
            return [
                'id' => $post['id'],
                'title' => $post['title'],
                'excerpt' => $post['excerpt'],
                'category' => $post['category'],
                'date' => $post['created_at'],
                'author' => 'Tech Review Team',
                'readTime' => '5 min read',
                'featured' => false,
                'slug' => $post['id'] // Using ID as slug for now
            ];
        }, $posts);
        
        echo json_encode($formattedPosts);
    } catch (Exception $e) {
        http_response_code(500);
        echo json_encode(['error' => 'Failed to fetch posts']);
    }
} else {
    http_response_code(405);
    echo json_encode(['error' => 'Method not allowed']);
}
?> 