-- ==================================================
-- File: nested_subquery.sql
-- Topic: Nested Subquery
-- Purpose: Find the highest-paid employee in HR.
-- Prerequisite: Run setup_subquery_tables.sql first.
-- ==================================================

USE CollegeDB;

SELECT
    EmployeeID,
    EmployeeName,
    Salary
FROM SubqueryEmployees
WHERE Salary = (
    SELECT MAX(Salary)
    FROM SubqueryEmployees
    WHERE DepartmentID = (
        SELECT DepartmentID
        FROM SubqueryDepartments
        WHERE DepartmentName = 'HR'
    )
);
