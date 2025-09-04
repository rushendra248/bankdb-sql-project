-- 1) Create schema
CREATE DATABASE IF NOT EXISTS bankdb DEFAULT CHARACTER SET utf8mb4;
USE bankdb;
-- 2) Customers
DROP TABLE IF EXISTS customers;
CREATE TABLE customers (
  CustomerID INT PRIMARY KEY,
  Name       VARCHAR(100) NOT NULL,
  Age        INT,
  Gender     ENUM('Male','Female') NOT NULL,
  City       VARCHAR(100),
  JoinDate   DATE,
  INDEX idx_customers_city (City),
  INDEX idx_customers_joindate (JoinDate)
);

-- 3) Accounts (1 account per customer in this synthetic set)
DROP TABLE IF EXISTS accounts;
CREATE TABLE accounts (
  AccountID   INT PRIMARY KEY,
  CustomerID  INT NOT NULL,
  AccountType ENUM('Savings','Checking','Credit') NOT NULL,
  Balance     DECIMAL(12,2) NOT NULL,
  OpenDate    DATE,
  CONSTRAINT fk_accounts_customer
    FOREIGN KEY (CustomerID) REFERENCES customers(CustomerID),
  INDEX idx_accounts_customer (CustomerID),
  INDEX idx_accounts_opendate (OpenDate),
  INDEX idx_accounts_type (AccountType)
);

-- 4) Transactions
DROP TABLE IF EXISTS transactions;
CREATE TABLE transactions (
  TransactionID   INT PRIMARY KEY,
  AccountID       INT NOT NULL,
  CustomerID      INT NOT NULL,
  TransactionDate DATE NOT NULL,
  TransactionType ENUM('Deposit','Withdrawal','Transfer','Payment') NOT NULL,
  Amount          DECIMAL(12,2) NOT NULL,
  CONSTRAINT fk_tx_account
    FOREIGN KEY (AccountID) REFERENCES accounts(AccountID),
  CONSTRAINT fk_tx_customer
    FOREIGN KEY (CustomerID) REFERENCES customers(CustomerID),
  INDEX idx_tx_account (AccountID),
  INDEX idx_tx_customer (CustomerID),
  INDEX idx_tx_date (TransactionDate),
  INDEX idx_tx_type (TransactionType)
);