# Admin Security Features

## Overview
This system implements enhanced security features for the admin login system to protect against brute force attacks and unauthorized access.

## Features Implemented

### 1. Auto Logout (30 minutes)
- **Session Timeout**: Admin sessions automatically expire after 30 minutes of inactivity
- **Frontend Check**: Session is checked every 5 minutes in the admin dashboard
- **Backend Validation**: Server validates session on each request

### 2. IP Blocking System
- **Failed Attempt Tracking**: Records failed login attempts by IP address and username
- **Blocking Threshold**: IP addresses are blocked after 5 consecutive failed attempts within 1 hour
- **Block Duration**: Blocked IPs remain blocked for 12 hours
- **Automatic Cleanup**: Expired blocks and old failed attempts are automatically cleaned up

## Database Tables

### failed_attempts
- `id`: Primary key
- `ip_address`: Client IP address
- `username`: Attempted username
- `attempt_time`: Timestamp of the attempt

### blocked_ips
- `id`: Primary key
- `ip_address`: Blocked IP address (unique)
- `blocked_until`: Expiration timestamp
- `reason`: Reason for blocking
- `created_at`: When the block was created

## Files

### Core Security Files
- `login_security.php`: Main security class handling all security features
- `admin_auth.php`: Updated authentication endpoint with security integration
- `cleanup_security.php`: Cleanup script for old records

### Frontend Updates
- `AdminLogin.tsx`: Updated to handle blocked IP responses
- `Admin.tsx`: Added periodic session checking
- `App.tsx`: Session validation on app load

## Usage

### Automatic Features
- All security features work automatically
- No manual intervention required
- Failed attempts are tracked automatically
- IP blocking happens automatically after threshold

### Manual Cleanup
To manually clean up old records, run:
```bash
php backend/cleanup_security.php
```

### Recommended Cron Job
Add this to your crontab to run cleanup daily:
```bash
0 2 * * * php /path/to/your/project/backend/cleanup_security.php
```

## Security Benefits

1. **Brute Force Protection**: Prevents automated attacks
2. **Session Security**: Automatic logout prevents session hijacking
3. **IP Tracking**: Monitors and blocks suspicious IP addresses
4. **Automatic Recovery**: Blocks expire automatically after 12 hours
5. **Database Cleanup**: Prevents database bloat from old records

## Error Messages

### Blocked IP
When an IP is blocked, users see:
"Access temporarily blocked due to multiple failed attempts. Please try again in X minutes."

### Session Expired
When session expires, users see:
"Your session has expired. Please log in again."

## Configuration

### Timeout Settings
- Session timeout: 30 minutes (1800 seconds)
- Failed attempt window: 1 hour
- Block duration: 12 hours
- Session check interval: 5 minutes

### Thresholds
- Failed attempts before blocking: 5 attempts
- Cleanup interval for failed attempts: 24 hours
- Cleanup interval for blocked IPs: Automatic (when expired) 