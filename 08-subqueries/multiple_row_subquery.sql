-- ==================================================
-- File: multiple_row_subquery.sql
-- Topic: Multiple-Row Subquery
-- Purpose: Find employees working in IT or HR departments.
-- Prerequisite: Run setup_subquery_tables.sql first.
-- ==================================================

USE CollegeDB;

SELECT
    E.EmployeeID,
    E.EmployeeName,
    E.Salary,
    E.DepartmentID
FROM SubqueryEmployees AS E
WHERE E.DepartmentID IN (
    SELECT D.DepartmentID
    FROM SubqueryDepartments AS D
    WHERE D.DepartmentName IN ('IT', 'HR')
);