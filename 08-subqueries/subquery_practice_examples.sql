-- ==================================================
-- File: subquery_practice_examples.sql
-- Topic: Subquery Practice Examples
-- Purpose: Practice average, maximum and minimum salary subqueries.
-- Prerequisite: Run setup_subquery_tables.sql first.
-- ==================================================

USE CollegeDB;

-- 1. Employees earning above average salary
SELECT
    EmployeeID,
    EmployeeName,
    Salary
FROM SubqueryEmployees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM SubqueryEmployees
);

-- 2. Employee(s) earning the highest salary
SELECT
    EmployeeID,
    EmployeeName,
    Salary
FROM SubqueryEmployees
WHERE Salary = (
    SELECT MAX(Salary)
    FROM SubqueryEmployees
);

-- 3. Employee(s) earning the lowest salary
SELECT
    EmployeeID,
    EmployeeName,
    Salary
FROM SubqueryEmployees
WHERE Salary = (
    SELECT MIN(Salary)
    FROM SubqueryEmployees
);
