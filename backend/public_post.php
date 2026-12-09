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
    if (!isset($_GET['id'])) {
        http_response_code(400);
        echo json_encode(['error' => 'Missing post ID']);
        exit;
    }
    
    $postId = $_GET['id'];
    
    try {
        // Get the blog post
        $stmt = $pdo->prepare('SELECT id, title, excerpt, category, content, status, created_at FROM posts WHERE id = ? AND status = "published"');
        $stmt->execute([$postId]);
        $post = $stmt->fetch();
        
        if (!$post) {
            http_response_code(404);
            echo json_encode(['error' => 'Post not found']);
            exit;
        }
        
        // Get products for this post
        $stmt = $pdo->prepare('SELECT id, name, image, description, price, rating, buyLink FROM products WHERE post_id = ?');
        $stmt->execute([$postId]);
        $products = $stmt->fetchAll();
        
        // Get pros and cons for each product
        $productsWithProsCons = [];
        foreach ($products as $product) {
            $stmt = $pdo->prepare('SELECT type, text FROM product_pros_cons WHERE product_id = ?');
            $stmt->execute([$product['id']]);
            $prosCons = $stmt->fetchAll();
            
            $pros = [];
            $cons = [];
            foreach ($prosCons as $item) {
                if ($item['type'] === 'pro') {
                    $pros[] = $item['text'];
                } else {
                    $cons[] = $item['text'];
                }
            }
            
            $productsWithProsCons[] = [
                'id' => $product['id'],
                'name' => $product['name'],
                'price' => $product['price'],
                'rating' => $product['rating'],
                'reviewCount' => 100, // Default value
                'image' => $product['image'] ?: '/placeholder.svg',
                'pros' => $pros,
                'cons' => $cons,
                'affiliateLink' => $product['buyLink'] ? (strpos($product['buyLink'], 'http') === 0 ? $product['buyLink'] : 'https://' . $product['buyLink']) : '',
                'description' => $product['description']
            ];
        }
        
        // Format the response
        $response = [
            'id' => $post['id'],
            'title' => $post['title'],
            'category' => $post['category'],
            'date' => $post['created_at'],
            'author' => 'Tech Review Team',
            'readTime' => '5 min read',
            'content' => $post['content'],
            'products' => $productsWithProsCons
        ];
        
        echo json_encode($response);
        
    } catch (Exception $e) {
        http_response_code(500);
        echo json_encode(['error' => 'Failed to fetch post']);
    }
} else {
    http_response_code(405);
    echo json_encode(['error' => 'Method not allowed']);
}
?> 