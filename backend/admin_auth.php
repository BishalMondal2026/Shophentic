<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, GET, DELETE, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit;
}
session_start();
header('Content-Type: application/json');
require_once __DIR__ . '/db.php';
require_once __DIR__ . '/login_security.php';

$method = $_SERVER['REQUEST_METHOD'];
$security = new LoginSecurity($pdo);

if ($method === 'POST') {
    // Login
    $data = json_decode(file_get_contents('php://input'), true);
    $username = $data['username'] ?? '';
    $password = $data['password'] ?? '';
    
    // Check if IP is blocked
    $blockStatus = $security->isIPBlocked();
    if ($blockStatus['blocked']) {
        http_response_code(403);
        echo json_encode([
            'error' => 'Access temporarily blocked due to multiple failed attempts',
            'blocked_until' => $blockStatus['blocked_until'],
            'remaining_minutes' => round($blockStatus['remaining_time'] / 60)
        ]);
        exit;
    }
    
    $stmt = $pdo->prepare('SELECT * FROM admins WHERE username = ?');
    $stmt->execute([$username]);
    $admin = $stmt->fetch();
    
    if ($admin && password_verify($password, $admin['password_hash'])) {
        // Successful login - clear failed attempts
        $security->clearFailedAttempts($username);
        $_SESSION['admin_id'] = $admin['id'];
        $_SESSION['LAST_ACTIVITY'] = time();
        echo json_encode(['success' => true]);
    } else {
        // Failed login - record the attempt
        $security->recordFailedAttempt($username);
        http_response_code(401);
        echo json_encode(['error' => 'Invalid credentials']);
    }
    exit;
}

if ($method === 'DELETE') {
    // Logout
    session_destroy();
    echo json_encode(['success' => true]);
    exit;
}

if ($method === 'GET') {
    // Check session
    if (isset($_SESSION['admin_id'])) {
        if (isset($_SESSION['LAST_ACTIVITY']) && (time() - $_SESSION['LAST_ACTIVITY'] > 1800)) {
            session_unset();
            session_destroy();
            echo json_encode(['authenticated' => false]);
        } else {
            $_SESSION['LAST_ACTIVITY'] = time();
            echo json_encode(['authenticated' => true]);
        }
    } else {
        echo json_encode(['authenticated' => false]);
    }
    exit;
}

http_response_code(405);
echo json_encode(['error' => 'Method not allowed']); 