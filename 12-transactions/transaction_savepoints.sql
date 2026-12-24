-- ==================================================
-- Title   : Transaction Savepoints
-- Purpose : Understand SAVEPOINT and ROLLBACK TO SAVEPOINT.
-- Database: MySQL 8.0+
-- ==================================================

USE CollegeDB;

DROP TABLE IF EXISTS SavepointAccounts;

CREATE TABLE SavepointAccounts (
    AccountID INT PRIMARY KEY,
    AccountHolder VARCHAR(50) NOT NULL,
    Balance DECIMAL(10,2) NOT NULL CHECK (Balance >= 0)
) ENGINE = InnoDB;

INSERT INTO SavepointAccounts VALUES
(1, 'Amit', 10000.00),
(2, 'Karan', 8000.00),
(3, 'Neha', 5000.00);

SELECT * FROM SavepointAccounts;

START TRANSACTION;

-- First transfer.
UPDATE SavepointAccounts
SET Balance = Balance - 1000
WHERE AccountID = 1;

UPDATE SavepointAccounts
SET Balance = Balance + 1000
WHERE AccountID = 2;

SAVEPOINT AfterFirstTransfer;

-- Second transfer.
UPDATE SavepointAccounts
SET Balance = Balance - 500
WHERE AccountID = 2;

UPDATE SavepointAccounts
SET Balance = Balance + 500
WHERE AccountID = 3;

-- Undo only the second transfer.
ROLLBACK TO SAVEPOINT AfterFirstTransfer;

-- Keep the first transfer.
COMMIT;

-- Verify final balances.
SELECT * FROM SavepointAccounts;
