-- Create a dedicated MySQL user for the ATM application
-- Run this in MySQL as root

-- Step 1: Create the user
CREATE USER IF NOT EXISTS 'atmuser'@'localhost' IDENTIFIED BY 'Vikesh21';

-- Step 2: Grant all privileges on the bank database
GRANT ALL PRIVILEGES ON bank.* TO 'atmuser'@'localhost';

-- Step 3: If you want to allow connections from 127.0.0.1 as well
CREATE USER IF NOT EXISTS 'atmuser'@'127.0.0.1' IDENTIFIED BY 'Vikesh21';
GRANT ALL PRIVILEGES ON bank.* TO 'atmuser'@'127.0.0.1';

-- Step 4: Apply the changes
FLUSH PRIVILEGES;

-- Step 5: Verify the user was created
SELECT user, host FROM mysql.user WHERE user = 'atmuser';


