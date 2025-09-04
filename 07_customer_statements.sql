-- Statement for one customer (replace :cust_id)
SET @cust_id = 12;
SELECT t.TransactionDate, t.TransactionType, FORMAT(t.Amount,2) AS Amount
FROM transactions t
WHERE t.CustomerID = @cust_id
  AND t.TransactionDate >= (CURDATE() - INTERVAL 30 DAY)
ORDER BY t.TransactionDate DESC;