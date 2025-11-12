-- Test MySQL Connection and Authentication
-- Run this in MySQL to verify and fix authentication if needed

-- 1. Check current user authentication plugin
SELECT user, host, plugin FROM mysql.user WHERE user = 'root';

-- 2. If the plugin is 'caching_sha2_password' and you're getting connection errors,
--    you can change it to 'mysql_native_password' (older but more compatible):
--    ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY 'Vikesh21';
--    FLUSH PRIVILEGES;

-- 3. Verify the change
SELECT user, host, plugin FROM mysql.user WHERE user = 'root';


