-- ==================================================
-- File: single_row_subquery.sql
-- Topic: Single-Row Subquery
-- Purpose: Find employees earning above the average salary.
-- Prerequisite: Run setup_subquery_tables.sql first.
-- ==================================================

USE CollegeDB;

SELECT
    EmployeeID,
    EmployeeName,
    Salary
FROM SubqueryEmployees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM SubqueryEmployees
);