-- Monthly deposits vs outflows (withdrawal/payment/transfer) and net
SELECT
  DATE_FORMAT(TransactionDate, '%Y-%m') AS YearMonth,
  SUM(CASE WHEN TransactionType = 'Deposit'    THEN Amount ELSE 0 END) AS Deposits,
  SUM(CASE WHEN TransactionType IN ('Withdrawal','Payment','Transfer')
           THEN Amount ELSE 0 END) AS Outflows,
  SUM(CASE WHEN TransactionType = 'Deposit'    THEN Amount ELSE 0 END)
  - SUM(CASE WHEN TransactionType IN ('Withdrawal','Payment','Transfer')
             THEN Amount ELSE 0 END) AS NetFlow
FROM transactions
GROUP BY YearMonth
ORDER BY YearMonth;