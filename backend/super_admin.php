<?php
session_start();
require_once __DIR__ . '/db.php';

// If session exists but expired, destroy it
if (isset($_SESSION['admin_id']) && isset($_SESSION['LAST_ACTIVITY']) && (time() - $_SESSION['LAST_ACTIVITY'] > 900)) {
    session_unset();
    session_destroy();
}
// If already logged in, redirect to dashboard
if (isset($_SESSION['admin_id'])) {
    header('Location: /admin_dashboard.php');
    exit;
}

$error = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $username = $_POST['username'] ?? '';
    $password = $_POST['password'] ?? '';
    $stmt = $pdo->prepare('SELECT * FROM admins WHERE username = ?');
    $stmt->execute([$username]);
    $admin = $stmt->fetch();
    if ($admin && password_verify($password, $admin['password_hash'])) {
        $_SESSION['admin_id'] = $admin['id'];
        $_SESSION['LAST_ACTIVITY'] = time();
        header('Location: /admin_dashboard.php');
        exit;
    } else {
        $error = 'Invalid username or password';
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login</title>
    <style>
        :root {
            --bg-color: #f4f4f4;
            --box-bg: #fff;
            --text-color: #333;
            --border-color: #ccc;
            --error-color: #c00;
            --button-bg: #007bff;
            --button-hover: #0056b3;
        }

        @media (prefers-color-scheme: dark) {
            :root {
                --bg-color: #1a1a1a;
                --box-bg: #2d2d2d;
                --text-color: #e0e0e0;
                --border-color: #555;
                --error-color: #ff6b6b;
                --button-bg: #007bff;
                --button-hover: #0056b3;
            }
        }

        body { 
            display: flex; 
            align-items: center; 
            justify-content: center; 
            height: 100vh; 
            background: var(--bg-color);
            color: var(--text-color);
            margin: 0;
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
        }
        
        .login-box { 
            background: var(--box-bg); 
            padding: 2rem; 
            border-radius: 8px; 
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
            border: 1px solid var(--border-color);
            min-width: 320px;
        }
        
        .login-box h2 { 
            margin-bottom: 1.5rem;
            color: var(--text-color);
            text-align: center;
        }
        
        .login-box input { 
            width: 100%; 
            padding: 0.75rem; 
            margin-bottom: 1rem; 
            border: 1px solid var(--border-color); 
            border-radius: 4px;
            background: var(--box-bg);
            color: var(--text-color);
            box-sizing: border-box;
        }
        
        .login-box input:focus {
            outline: none;
            border-color: var(--button-bg);
            box-shadow: 0 0 0 2px rgba(0, 123, 255, 0.25);
        }
        
        .login-box button { 
            width: 100%; 
            padding: 0.75rem; 
            background: var(--button-bg); 
            color: #fff; 
            border: none; 
            border-radius: 4px; 
            cursor: pointer;
            font-size: 1rem;
            font-weight: 500;
            transition: background-color 0.2s;
        }
        
        .login-box button:hover {
            background: var(--button-hover);
        }
        
        .login-box .error { 
            color: var(--error-color); 
            margin-bottom: 1rem;
            padding: 0.5rem;
            background: rgba(255, 107, 107, 0.1);
            border-radius: 4px;
            text-align: center;
        }
    </style>
</head>
<body>
    <form class="login-box" method="POST">
        <h2>Admin Login</h2>
        <?php if ($error): ?>
            <div class="error"><?php echo htmlspecialchars($error); ?></div>
        <?php endif; ?>
        <input type="text" name="username" placeholder="Username" required autofocus>
        <input type="password" name="password" placeholder="Password" required>
        <button type="submit">Login</button>
    </form>
</body>
</html> 