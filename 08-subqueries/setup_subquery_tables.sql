
-- ==================================================
-- File: setup_subquery_tables.sql
-- Topic: Subquery Practice Setup
-- Purpose: Create reusable tables for subquery examples.
-- ==================================================

USE CollegeDB;

DROP TABLE IF EXISTS SubqueryEmployees;
DROP TABLE IF EXISTS SubqueryDepartments;

CREATE TABLE SubqueryDepartments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL
);

CREATE TABLE SubqueryEmployees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50) NOT NULL,
    Salary INT NOT NULL,
    DepartmentID INT
);

INSERT INTO SubqueryDepartments
    (DepartmentID, DepartmentName)
VALUES
    (1, 'IT'),
    (2, 'HR'),
    (3, 'Management');

INSERT INTO SubqueryEmployees
    (EmployeeID, EmployeeName, Salary, DepartmentID)
VALUES
    (1, 'Rahul', 30000, 1),
    (2, 'Priya', 45000, 2),
    (3, 'Amit', 50000, 1),
    (4, 'Neha', 35000, 3),
    (5, 'Karan', 60000, 2);
