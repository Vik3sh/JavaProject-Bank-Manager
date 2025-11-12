-- Quick Database Connection Verification Script
-- Run this in MySQL to verify the database and tables exist

-- 1. Show all databases (should see 'bank' in the list)
SHOW DATABASES;

-- 2. Use the bank database
USE bank;

-- 3. Show all tables (should see 'accounts' and 'transactions')
SHOW TABLES;

-- 4. Check if accounts table has data
SELECT COUNT(*) AS total_accounts FROM accounts;

-- 5. View all accounts
SELECT * FROM accounts;

-- 6. Check if transactions table exists
SELECT COUNT(*) AS total_transactions FROM transactions;


