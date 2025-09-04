SET @cust_id = 42;

SELECT 
    t.TransactionDate,
    t.TransactionType,
    FORMAT(t.Amount, 2) AS Amount
FROM transactions t
WHERE t.CustomerID = @cust_id
ORDER BY t.Amount DESC
LIMIT 5;