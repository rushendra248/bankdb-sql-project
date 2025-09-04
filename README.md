# bankdb-sql-project
SQL Bank Database Project – includes DDL, sanity checks, and analytical queries (KPIs, inflow/outflow, customer statements, top transactions).

# 🏦 BankDB SQL Project

This project demonstrates how SQL can be used for **banking analytics** using MySQL Workbench.  
It includes schema creation, sanity checks, and analytical queries to derive meaningful insights.

---

## 📂 Project Structure
- `01_create_tables.sql` → Database & table creation (DDL)  
- `03_sanity_checks.sql` → Data validation queries  
- `04_kpis.sql` → Key performance indicators (customers, accounts, balances)  
- `05_monthly_inflow_outflow.sql` → Revenue and expense trends  
- `06_top_cities_accounts.sql` → Account distribution by city & type  
- `07_customer_statements.sql` → Last 30 days transactions per customer  
- `08_top_transactions.sql` → Top 5 biggest customer transactions  

---

## 🔑 Key Insights
✔️ Track **total customers, accounts, and balances**  
✔️ Identify **monthly inflows & outflows**  
✔️ Find **top-performing cities & account types**  
✔️ Generate **customer statements** dynamically  
✔️ Detect **highest transactions** for monitoring  

---

## 📝 Example Queries

### 1️⃣ Key KPIs (Customers, Accounts, Transactions)
```sql
SELECT 'customers' AS TableName, COUNT(*) AS TotalRows FROM customers
UNION ALL
SELECT 'accounts', COUNT(*) FROM accounts
UNION ALL
SELECT 'transactions', COUNT(*) FROM transactions;
2️⃣ Monthly Inflow vs Outflow
sql
Copy code
SELECT 
    DATE_FORMAT(TransactionDate, '%Y-%m') AS YearMonth,
    SUM(CASE WHEN TransactionType='Deposit' THEN Amount ELSE 0 END) AS TotalInflow,
    SUM(CASE WHEN TransactionType='Withdrawal' THEN Amount ELSE 0 END) AS TotalOutflow
FROM transactions
GROUP BY YearMonth
ORDER BY YearMonth;
3️⃣ Customer Statement (Last 30 Days)
sql
Copy code
SET @cust_id = 42;
SELECT 
    t.TransactionDate, 
    t.TransactionType, 
    FORMAT(t.Amount, 2) AS Amount
FROM transactions t
WHERE t.CustomerID = @cust_id
  AND t.TransactionDate >= (CURDATE() - INTERVAL 30 DAY)
ORDER BY t.TransactionDate DESC;
🛠️ Tools Used
MySQL Workbench – database & query execution

CSV Import Wizard – to load customer, account, and transaction data

SQL – for analytics queries and KPIs

