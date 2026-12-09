<?php
// db.php - MySQL connection using PDO
// Load configuration securely
$config = require_once __DIR__ . '/config.php';

$host = $config['db']['host'];
$db   = $config['db']['name'];
$user = $config['db']['user'];
$pass = $config['db']['pass'];
$charset = $config['db']['charset'];

$dsn = "mysql:host=$host;dbname=$db;charset=$charset";
$options = [
    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES   => false,
];

try {
    // Check if environment variables are loaded
    if (empty($host) || empty($db) || empty($user) || empty($pass)) {
        throw new Exception('Database configuration not found. Please check environment variables.');
    }
    
    $pdo = new PDO($dsn, $user, $pass, $options);
} catch (Exception $e) {
    http_response_code(500);
    echo json_encode(['error' => 'Database connection failed']);
    exit;
} 