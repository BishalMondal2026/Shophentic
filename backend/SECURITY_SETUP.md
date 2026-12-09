# Database Security Setup Guide

## 🔒 **IMPORTANT: Secure Your Database Credentials**

Your database credentials are currently exposed in the code. Follow these steps to secure them:

## **Step 1: Set Environment Variables (Recommended)**

### **For Apache/Linux:**
1. Create a `.env` file in your backend directory:
```bash
DB_HOST=srv2196.hstgr.io
DB_NAME=u428963794_shophentic
DB_USER=u428963794_shophentic
DB_PASS=bBishal@123
```

2. Add to your Apache configuration or `.htaccess`: 
```apache
SetEnv DB_HOST srv2196.hstgr.io
SetEnv DB_NAME u428963794_shophentic
SetEnv DB_USER u428963794_shophentic
SetEnv DB_PASS bBishal@123
```

### **For cPanel:**
1. Go to cPanel → Software → Setup Node.js App
2. Add environment variables in the app configuration

### **For Direct Admin:**
1. Create a `.env` file outside web root
2. Use PHP's `getenv()` function to read variables

## **Step 2: File Protection**

The `.htaccess` file has been created to protect sensitive files:
- `config.php` - Protected
- `db.php` - Protected  
- `.env` files - Protected
- All non-PHP files - Protected

## **Step 3: Alternative Methods**

### **Option A: Move config outside web root**
```php
// Move config.php to /home/user/private/config.php
$config = require_once '/home/user/private/config.php';
```

### **Option B: Use .env file with dotenv library**
```bash
composer require vlucas/phpdotenv
```

```php
require_once 'vendor/autoload.php';
$dotenv = Dotenv\Dotenv::createImmutable(__DIR__);
$dotenv->load();
```

## **Step 4: Update Your Password**

1. Change your database password immediately
2. Update the environment variable or config file
3. Test the connection

## **Security Checklist**

- [ ] Database credentials moved to environment variables
- [ ] `.env` file created with actual credentials
- [ ] `.htaccess` file protecting sensitive files
- [ ] Database password changed
- [ ] Config files outside web root (if possible)
- [ ] Error messages don't expose database details
- [ ] Regular security updates

## **Current Security Features**

✅ **IP Blocking**: 5 failed attempts → 12 hour block
✅ **Session Timeout**: 30 minutes auto-logout
✅ **File Protection**: Sensitive files blocked from web access
✅ **Error Handling**: No database details in error messages
✅ **Security Headers**: XSS protection, content type options

## **Emergency Actions**

If you suspect a security breach:

1. **Immediately change database password**
2. **Check server logs for unauthorized access**
3. **Review failed login attempts**
4. **Update all credentials**
5. **Contact your hosting provider**

## **Monitoring**

- Check `/backend/cleanup_security.php` logs
- Monitor failed login attempts
- Review blocked IP addresses
- Regular security audits

**Remember**: Never commit database credentials to version control! 