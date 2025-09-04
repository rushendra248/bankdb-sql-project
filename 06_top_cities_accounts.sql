-- Top cities by total account balances
SELECT c.City, FORMAT(SUM(a.Balance),2) AS TotalBalance
FROM accounts a
JOIN customers c ON a.CustomerID = c.CustomerID
GROUP BY c.City
ORDER BY SUM(a.Balance) DESC
LIMIT 10;

-- Distribution by account type
SELECT AccountType, COUNT(*) AS Accounts, FORMAT(SUM(Balance),2) AS TotalBalance
FROM accounts
GROUP BY AccountType
ORDER BY TotalBalance DESC;



