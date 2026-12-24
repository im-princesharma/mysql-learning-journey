-- ==================================================
-- File: setup_index_tables.sql
-- Purpose: Reusable tables for index examples.
-- ==================================================

USE CollegeDB;

DROP TABLE IF EXISTS IndexStaff;
DROP TABLE IF EXISTS IndexUsers;

CREATE TABLE IndexStaff (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50) NOT NULL,
    Department VARCHAR(30) NOT NULL,
    Salary DECIMAL(10,2) NOT NULL
);

INSERT INTO IndexStaff VALUES
(1,'Rahul','IT',50000),
(2,'Priya','HR',45000),
(3,'Amit','IT',60000),
(4,'Neha','Finance',55000),
(5,'Karan','IT',70000);

CREATE TABLE IndexUsers (
    UserID INT PRIMARY KEY,
    UserName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL
);

INSERT INTO IndexUsers VALUES
(1,'Rahul','rahul@gmail.com'),
(2,'Priya','priya@gmail.com'),
(3,'Amit','amit@gmail.com');
