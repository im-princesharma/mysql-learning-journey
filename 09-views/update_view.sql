-- ==================================================
-- File: update_view.sql
-- Title: Update View
-- Purpose: Modify base-table data through an updatable view.
-- Prerequisite: Run setup_view_tables.sql first.
-- ==================================================

USE CollegeDB;

CREATE OR REPLACE VIEW EmployeeBasicInfo AS
SELECT
    EmployeeID,
    EmployeeName,
    Department
FROM ViewEmployees;

-- Display original data
SELECT * FROM EmployeeBasicInfo;

-- Update department through the view
UPDATE EmployeeBasicInfo
SET Department = 'Administration'
WHERE EmployeeID = 1;

-- Verify the change through the view
SELECT * FROM EmployeeBasicInfo;

-- Verify the change in the base table
SELECT * FROM ViewEmployees;

-- Perform another update
UPDATE EmployeeBasicInfo
SET Department = 'HR'
WHERE EmployeeID = 3;

-- Verify the final data
SELECT * FROM ViewEmployees;