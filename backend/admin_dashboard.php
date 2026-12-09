<?php
session_start();
if (isset($_SESSION['admin_id'])) {
    if (isset($_SESSION['LAST_ACTIVITY']) && (time() - $_SESSION['LAST_ACTIVITY'] > 900)) {
        session_unset();
        session_destroy();
        header('Location: /super_admin.php');
        exit;
    }
    $_SESSION['LAST_ACTIVITY'] = time();
} else {
    header('Location: /super_admin.php');
    exit;
}

// Handle logout
if (isset($_GET['logout'])) {
    session_destroy();
    header('Location: /super_admin.php');
    exit;
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard</title>
    <style>
        :root {
            --bg-color: #f4f4f4;
            --box-bg: #fff;
            --text-color: #333;
            --border-color: #ccc;
            --button-bg: #c00;
            --button-hover: #a00;
        }

        @media (prefers-color-scheme: dark) {
            :root {
                --bg-color: #1a1a1a;
                --box-bg: #2d2d2d;
                --text-color: #e0e0e0;
                --border-color: #555;
                --button-bg: #c00;
                --button-hover: #a00;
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
        
        .dashboard-box { 
            background: var(--box-bg); 
            padding: 2rem; 
            border-radius: 8px; 
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
            border: 1px solid var(--border-color);
            text-align: center;
            min-width: 320px;
        }
        
        .dashboard-box h2 { 
            margin-bottom: 1rem;
            color: var(--text-color);
        }
        
        .dashboard-box p {
            color: var(--text-color);
            margin-bottom: 1rem;
        }
        
        .dashboard-box a { 
            display: inline-block; 
            margin-top: 1rem; 
            padding: 0.75rem 1.5rem; 
            background: var(--button-bg); 
            color: #fff; 
            border: none; 
            border-radius: 4px; 
            text-decoration: none; 
            cursor: pointer;
            font-weight: 500;
            transition: background-color 0.2s;
        }
        
        .dashboard-box a:hover {
            background: var(--button-hover);
        }
    </style>
</head>
<body>
    <div class="dashboard-box">
        <h2>Welcome, Admin!</h2>
        <p>You are now logged in to the admin dashboard.</p>
        <a href="?logout=1">Logout</a>
    </div>
</body>
</html> 