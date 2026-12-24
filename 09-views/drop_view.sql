-- ==================================================
-- File: drop_view.sql
-- Title: Drop View
-- Purpose: Create, use and remove a database view.
-- Prerequisite: Run setup_view_tables.sql first.
-- ==================================================

USE CollegeDB;

CREATE OR REPLACE VIEW TemporaryView AS
SELECT
    EmployeeID,
    EmployeeName
FROM ViewEmployees;

-- Display the view
SELECT * FROM TemporaryView;

-- Remove the view
DROP VIEW IF EXISTS TemporaryView;

-- Verify remaining views
SHOW FULL TABLES
WHERE Table_type = 'VIEW';