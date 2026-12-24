-- ==================================================
-- Title   : Normalization Practice
-- Purpose : Practice identifying and reducing redundancy.
-- Database: MySQL 8.0+
-- ==================================================

USE CollegeDB;

-- Example 1: Identify repeated department data.
DROP TABLE IF EXISTS PracticeEmployees;

CREATE TABLE PracticeEmployees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    DepartmentName VARCHAR(50),
    DepartmentLocation VARCHAR(50)
);

INSERT INTO PracticeEmployees VALUES
(1, 'Amit', 'IT', 'Noida'),
(2, 'Karan', 'IT', 'Noida'),
(3, 'Neha', 'HR', 'Delhi');

SELECT * FROM PracticeEmployees;

-- Improved design: Separate department information.
DROP TABLE IF EXISTS PracticeEmployees_Normalized;
DROP TABLE IF EXISTS PracticeDepartments;

CREATE TABLE PracticeDepartments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50),
    DepartmentLocation VARCHAR(50)
);

CREATE TABLE PracticeEmployees_Normalized (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID)
        REFERENCES PracticeDepartments(DepartmentID)
);

INSERT INTO PracticeDepartments VALUES
(1, 'IT', 'Noida'),
(2, 'HR', 'Delhi');

INSERT INTO PracticeEmployees_Normalized VALUES
(1, 'Amit', 1),
(2, 'Karan', 1),
(3, 'Neha', 2);

-- Compare the normalized result.
SELECT
    e.EmployeeID,
    e.EmployeeName,
    d.DepartmentName,
    d.DepartmentLocation
FROM PracticeEmployees_Normalized e
JOIN PracticeDepartments d
    ON e.DepartmentID = d.DepartmentID;

-- Example 2: Check for duplicate department records.
SELECT
    DepartmentName,
    COUNT(*) AS EmployeeCount
FROM PracticeEmployees
GROUP BY DepartmentName;
