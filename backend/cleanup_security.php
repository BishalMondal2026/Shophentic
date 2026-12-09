<?php
// cleanup_security.php - Clean up old security records
// This script should be run periodically (e.g., via cron job) to clean up old records

require_once __DIR__ . '/db.php';
require_once __DIR__ . '/login_security.php';

$security = new LoginSecurity($pdo);

try {
    $security->cleanupOldRecords();
    echo "Security cleanup completed successfully.\n";
} catch (Exception $e) {
    echo "Error during cleanup: " . $e->getMessage() . "\n";
    exit(1);
} 