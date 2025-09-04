USE bankdb;

-- Row counts
SELECT 'customers' AS t, COUNT(*) FROM customers
UNION ALL SELECT 'accounts', COUNT(*) FROM accounts
UNION ALL SELECT 'transactions', COUNT(*) FROM transactions;

-- Sample data
SELECT * FROM customers LIMIT 5;
SELECT * FROM accounts LIMIT 5;
SELECT * FROM transactions ORDER BY TransactionDate DESC LIMIT 5;

-- Date ranges
SELECT MIN(TransactionDate) AS min_tx, MAX(TransactionDate) AS max_tx FROM transactions;

-- Referential integrity
SELECT COUNT(*) AS orphan_accounts
FROM accounts a LEFT JOIN customers c ON a.CustomerID=c.CustomerID
WHERE c.CustomerID IS NULL;

SELECT COUNT(*) AS orphan_tx_accounts
FROM transactions t LEFT JOIN accounts a ON t.AccountID=a.AccountID
WHERE a.AccountID IS NULL;