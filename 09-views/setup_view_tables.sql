-- ==================================================
-- File: setup_view_tables.sql
-- Topic: Views Practice Setup
-- Purpose: Create reusable employee data for view examples.
-- ==================================================

USE CollegeDB;

DROP VIEW IF EXISTS EmployeeSummary,
                    TemporaryView,
                    EmployeeBasicInfo,
                    HighSalaryEmployees,
                    FinanceEmployees,
                    EmployeeSalaryReport,
                    ITEmployees;

DROP TABLE IF EXISTS ViewEmployees;

CREATE TABLE ViewEmployees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50) NOT NULL,
    Department VARCHAR(30) NOT NULL,
    Salary DECIMAL(10,2) NOT NULL
);

INSERT INTO ViewEmployees
    (EmployeeID, EmployeeName, Department, Salary)
VALUES
    (1, 'Rahul', 'IT', 50000),
    (2, 'Priya', 'HR', 45000),
    (3, 'Amit', 'IT', 60000),
    (4, 'Neha', 'Finance', 55000),
    (5, 'Karan', 'Marketing', 40000);
