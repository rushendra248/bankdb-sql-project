-- Overall KPIs
SELECT 
  FORMAT(SUM(Amount), 2)  AS TotalTransactionAmount,
  COUNT(DISTINCT TransactionID) AS TotalTransactions,
  COUNT(DISTINCT CustomerID)   AS ActiveCustomers
FROM transactions;

-- Total balances across accounts
SELECT FORMAT(SUM(Balance), 2) AS TotalBankBalances
FROM accounts;


