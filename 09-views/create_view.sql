-- ==================================================
-- File: create_view.sql
-- Title: Create View
-- Purpose: Create and query a database view.
-- Prerequisite: Run setup_view_tables.sql first.
-- ==================================================

USE CollegeDB;

CREATE OR REPLACE VIEW EmployeeSummary AS
SELECT
    EmployeeID,
    EmployeeName,
    Department
FROM ViewEmployees;

-- Display all records
SELECT * FROM EmployeeSummary;

-- Display selected columns
SELECT
    EmployeeName,
    Department
FROM EmployeeSummary;

-- Display records in alphabetical order
SELECT *
FROM EmployeeSummary
ORDER BY EmployeeName;