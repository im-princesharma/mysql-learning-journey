
-- ==================================================
-- File: merge_dml_examples.sql
-- Topic: Combined DML Operations
-- Purpose: Demonstrate INSERT, UPDATE, REPLACE,
--          and DELETE in one workflow.
-- ==================================================

USE CollegeDB;

-- Dedicated demo table; safe to recreate.
DROP TABLE IF EXISTS DMLStudent;

CREATE TABLE DMLStudent (
    Student_ID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    City VARCHAR(50)
);

-- INSERT
INSERT INTO DMLStudent (Student_ID, Name, Age, City)
VALUES (20, 'Rohan', 20, 'Delhi');

-- UPDATE
UPDATE DMLStudent
SET Age = 21
WHERE Student_ID = 20;

-- REPLACE: replaces the row with the same primary key.
REPLACE INTO DMLStudent (Student_ID, Name, Age, City)
VALUES (20, 'Rohan Sharma', 21, 'Delhi');

-- DELETE
DELETE FROM DMLStudent
WHERE Student_ID = 20;

-- Display final data (empty after DELETE).
SELECT * FROM DMLStudent;
