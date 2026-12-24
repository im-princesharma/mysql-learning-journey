-- ==================================================
-- File: correlated_subquery.sql
-- Topic: Correlated Subquery
-- Purpose: Find employees earning above their department's average salary.
-- Prerequisite: Run setup_subquery_tables.sql first.
-- ==================================================

USE CollegeDB;

SELECT
    E1.EmployeeID,
    E1.EmployeeName,
    E1.Salary,
    E1.DepartmentID
FROM SubqueryEmployees AS E1
WHERE E1.Salary > (
    SELECT AVG(E2.Salary)
    FROM SubqueryEmployees AS E2
    WHERE E2.DepartmentID = E1.DepartmentID
);