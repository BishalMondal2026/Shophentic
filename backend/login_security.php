<?php
// login_security.php - Handle login security features
require_once __DIR__ . '/db.php';

class LoginSecurity {
    private $pdo;
    
    public function __construct($pdo) {
        $this->pdo = $pdo;
        $this->createTables();
    }
    
    private function createTables() {
        // Create failed_attempts table if it doesn't exist
        $this->pdo->exec("
            CREATE TABLE IF NOT EXISTS failed_attempts (
                id INT AUTO_INCREMENT PRIMARY KEY,
                ip_address VARCHAR(45) NOT NULL,
                username VARCHAR(255) NOT NULL,
                attempt_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                INDEX idx_ip_time (ip_address, attempt_time),
                INDEX idx_username_time (username, attempt_time)
            )
        ");
        
        // Create blocked_ips table if it doesn't exist
        $this->pdo->exec("
            CREATE TABLE IF NOT EXISTS blocked_ips (
                id INT AUTO_INCREMENT PRIMARY KEY,
                ip_address VARCHAR(45) NOT NULL UNIQUE,
                blocked_until TIMESTAMP NOT NULL,
                reason VARCHAR(255) DEFAULT 'Multiple failed login attempts',
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                INDEX idx_ip_blocked (ip_address, blocked_until)
            )
        ");
    }
    
    public function getClientIP() {
        $ipKeys = ['HTTP_X_FORWARDED_FOR', 'HTTP_X_REAL_IP', 'HTTP_CLIENT_IP', 'REMOTE_ADDR'];
        foreach ($ipKeys as $key) {
            if (array_key_exists($key, $_SERVER) === true) {
                foreach (explode(',', $_SERVER[$key]) as $ip) {
                    $ip = trim($ip);
                    if (filter_var($ip, FILTER_VALIDATE_IP, FILTER_FLAG_NO_PRIV_RANGE | FILTER_FLAG_NO_RES_RANGE) !== false) {
                        return $ip;
                    }
                }
            }
        }
        return $_SERVER['REMOTE_ADDR'] ?? '0.0.0.0';
    }
    
    public function isIPBlocked($ip = null) {
        if ($ip === null) {
            $ip = $this->getClientIP();
        }
        
        $stmt = $this->pdo->prepare("
            SELECT blocked_until FROM blocked_ips 
            WHERE ip_address = ? AND blocked_until > NOW()
        ");
        $stmt->execute([$ip]);
        $result = $stmt->fetch();
        
        if ($result) {
            return [
                'blocked' => true,
                'blocked_until' => $result['blocked_until'],
                'remaining_time' => strtotime($result['blocked_until']) - time()
            ];
        }
        
        return ['blocked' => false];
    }
    
    public function recordFailedAttempt($username) {
        $ip = $this->getClientIP();
        
        // Record the failed attempt
        $stmt = $this->pdo->prepare("
            INSERT INTO failed_attempts (ip_address, username) 
            VALUES (?, ?)
        ");
        $stmt->execute([$ip, $username]);
        
        // Check if we need to block this IP
        $this->checkAndBlockIP($ip);
    }
    
    private function checkAndBlockIP($ip) {
        // Count failed attempts in the last hour
        $stmt = $this->pdo->prepare("
            SELECT COUNT(*) as count 
            FROM failed_attempts 
            WHERE ip_address = ? 
            AND attempt_time > DATE_SUB(NOW(), INTERVAL 1 HOUR)
        ");
        $stmt->execute([$ip]);
        $result = $stmt->fetch();
        
        if ($result['count'] >= 5) {
            // Block the IP for 12 hours
            $blockedUntil = date('Y-m-d H:i:s', strtotime('+12 hours'));
            
            $stmt = $this->pdo->prepare("
                INSERT INTO blocked_ips (ip_address, blocked_until) 
                VALUES (?, ?) 
                ON DUPLICATE KEY UPDATE blocked_until = ?
            ");
            $stmt->execute([$ip, $blockedUntil, $blockedUntil]);
        }
    }
    
    public function clearFailedAttempts($username) {
        $ip = $this->getClientIP();
        
        // Clear failed attempts for this IP and username
        $stmt = $this->pdo->prepare("
            DELETE FROM failed_attempts 
            WHERE ip_address = ? AND username = ?
        ");
        $stmt->execute([$ip, $username]);
    }
    
    public function cleanupOldRecords() {
        // Clean up failed attempts older than 24 hours
        $this->pdo->exec("
            DELETE FROM failed_attempts 
            WHERE attempt_time < DATE_SUB(NOW(), INTERVAL 24 HOUR)
        ");
        
        // Clean up expired blocked IPs
        $this->pdo->exec("
            DELETE FROM blocked_ips 
            WHERE blocked_until < NOW()
        ");
    }
} 