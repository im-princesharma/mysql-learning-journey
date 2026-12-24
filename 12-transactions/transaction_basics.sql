-- ==================================================
-- Title   : Transaction Basics
-- Purpose : Understand START TRANSACTION, COMMIT and ROLLBACK.
-- Database: MySQL 8.0+
-- ==================================================

USE CollegeDB;

DROP TABLE IF EXISTS TransactionAccounts;

CREATE TABLE TransactionAccounts (
    AccountID INT PRIMARY KEY,
    AccountHolder VARCHAR(50) NOT NULL,
    Balance DECIMAL(10,2) NOT NULL CHECK (Balance >= 0)
) ENGINE = InnoDB;

INSERT INTO TransactionAccounts VALUES
(1, 'Amit', 10000.00),
(2, 'Karan', 8000.00),
(3, 'Neha', 5000.00);

-- View initial balances.
SELECT * FROM TransactionAccounts;

-- Example 1: COMMIT a successful transfer.
START TRANSACTION;

UPDATE TransactionAccounts
SET Balance = Balance - 2000
WHERE AccountID = 1;

UPDATE TransactionAccounts
SET Balance = Balance + 2000
WHERE AccountID = 2;

COMMIT;

-- Verify committed balances.
SELECT * FROM TransactionAccounts;

-- Example 2: ROLLBACK an unsuccessful operation.
START TRANSACTION;

UPDATE TransactionAccounts
SET Balance = Balance - 1000
WHERE AccountID = 2;

UPDATE TransactionAccounts
SET Balance = Balance + 1000
WHERE AccountID = 3;

-- Cancel both updates.
ROLLBACK;

-- Balances should remain unchanged after rollback.
SELECT * FROM TransactionAccounts;
