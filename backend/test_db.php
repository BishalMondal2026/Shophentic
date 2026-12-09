<?php
// Database connection test
header('Content-Type: application/json');

try {
    require_once __DIR__ . '/db.php';
    
    // Test basic connection
    $pdo->query('SELECT 1');
    
    // Test if tables exist
    $tables = ['admins', 'posts', 'products', 'product_pros_cons'];
    $existing_tables = [];
    
    foreach ($tables as $table) {
        try {
            $stmt = $pdo->query("SHOW TABLES LIKE '$table'");
            if ($stmt->rowCount() > 0) {
                $existing_tables[] = $table;
            }
        } catch (Exception $e) {
            // Table doesn't exist
        }
    }
    
    // Test admin table structure
    $admin_count = 0;
    try {
        $stmt = $pdo->query('SELECT COUNT(*) as count FROM admins');
        $result = $stmt->fetch();
        $admin_count = $result['count'];
    } catch (Exception $e) {
        // Table doesn't exist or has issues
    }
    
    echo json_encode([
        'status' => 'success',
        'message' => 'Database connection successful',
        'existing_tables' => $existing_tables,
        'admin_count' => $admin_count,
        'php_version' => PHP_VERSION,
        'pdo_drivers' => PDO::getAvailableDrivers()
    ]);
    
} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode([
        'status' => 'error',
        'message' => 'Database connection failed',
        'error' => $e->getMessage(),
        'php_version' => PHP_VERSION,
        'pdo_drivers' => PDO::getAvailableDrivers()
    ]);
} catch (Exception $e) {
    http_response_code(500);
    echo json_encode([
        'status' => 'error',
        'message' => 'General error',
        'error' => $e->getMessage()
    ]);
}
?> 