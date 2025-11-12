-- Fix MySQL Authentication for Java/Spring Boot Applications
-- Run this in MySQL if you're getting "Access denied" errors

-- Step 1: Check current authentication plugin
SELECT user, host, plugin FROM mysql.user WHERE user = 'root';

-- Step 2: Change to mysql_native_password (more compatible with Java)
ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY 'Vikesh21';
FLUSH PRIVILEGES;

-- Step 3: Verify the change
SELECT user, host, plugin FROM mysql.user WHERE user = 'root';

-- You should now see 'mysql_native_password' instead of 'caching_sha2_password'


