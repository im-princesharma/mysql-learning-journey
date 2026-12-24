-- ==================================================
-- File: view_with_condition.sql
-- Title: View With Condition
-- Purpose: Create and query a filtered employee view.
-- Prerequisite: Run setup_view_tables.sql first.
-- ==================================================

USE CollegeDB;

CREATE OR REPLACE VIEW ITEmployees AS
SELECT
    EmployeeID,
    EmployeeName,
    Salary
FROM ViewEmployees
WHERE Department = 'IT';

-- Display all IT employees
SELECT * FROM ITEmployees;

-- Display selected columns
SELECT
    EmployeeName,
    Salary
FROM ITEmployees;

-- Filter IT employees earning above 55000
SELECT *
FROM ITEmployees
WHERE Salary > 55000;

-- Count IT employees
SELECT COUNT(*) AS TotalITEmployees
FROM ITEmployees;
