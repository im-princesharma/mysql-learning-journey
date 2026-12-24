-- ==================================================
-- File: view_practice_examples.sql
-- Title: View Practice Examples
-- Purpose: Practice filtered, reporting and salary views.
-- Prerequisite: Run setup_view_tables.sql first.
-- ==================================================

USE CollegeDB;

-- 1. View employees earning above 50000
CREATE OR REPLACE VIEW HighSalaryEmployees AS
SELECT
    EmployeeID,
    EmployeeName,
    Department,
    Salary
FROM ViewEmployees
WHERE Salary > 50000;

SELECT * FROM HighSalaryEmployees;

-- 2. View employees working in Finance
CREATE OR REPLACE VIEW FinanceEmployees AS
SELECT
    EmployeeID,
    EmployeeName,
    Salary
FROM ViewEmployees
WHERE Department = 'Finance';

SELECT * FROM FinanceEmployees;

-- 3. Employee salary report
CREATE OR REPLACE VIEW EmployeeSalaryReport AS
SELECT
    EmployeeName,
    Department,
    Salary
FROM ViewEmployees;

SELECT *
FROM EmployeeSalaryReport
ORDER BY Salary DESC;

-- 4. Department-wise employee count
SELECT
    Department,
    COUNT(*) AS EmployeeCount
FROM ViewEmployees
GROUP BY Department;

-- 5. Overall average salary
SELECT
    AVG(Salary) AS AverageSalary
FROM ViewEmployees;

-- 6. High-salary employees in IT
SELECT *
FROM HighSalaryEmployees
WHERE Department = 'IT';