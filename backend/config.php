<?php
// config.php - Secure configuration file for Hostinger
// This file is protected by .htaccess

// Load configuration from environment variables (set in .htaccess)
$config = [
    'db' => [
        'host' => $_ENV['DB_HOST'] ?? getenv('DB_HOST'),
        'name' => $_ENV['DB_NAME'] ?? getenv('DB_NAME'),
        'user' => $_ENV['DB_USER'] ?? getenv('DB_USER'),
        'pass' => $_ENV['DB_PASS'] ?? getenv('DB_PASS'),
        'charset' => 'utf8mb4'
    ]
];

// Security settings
$config['security'] = [
    'session_timeout' => 1800, // 30 minutes
    'max_failed_attempts' => 5,
    'block_duration' => 43200, // 12 hours in seconds
    'cleanup_interval' => 86400 // 24 hours in seconds
];

return $config; 