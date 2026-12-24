
-- ==================================================
-- File: setup_join_tables.sql
-- Purpose: Prepare reusable tables for JOIN examples.
-- ==================================================

USE CollegeDB;

DROP TABLE IF EXISTS JoinStudent;
DROP TABLE IF EXISTS JoinDepartment;

CREATE TABLE JoinDepartment (
    Department_ID INT PRIMARY KEY,
    Department_Name VARCHAR(50) NOT NULL
);

CREATE TABLE JoinStudent (
    Student_ID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Department_ID INT
);

INSERT INTO JoinDepartment
    (Department_ID, Department_Name)
VALUES
    (1, 'Computer Science'),
    (2, 'Artificial Intelligence'),
    (3, 'Management');

INSERT INTO JoinStudent
    (Student_ID, Name, Department_ID)
VALUES
    (101, 'Rahul', 1),
    (102, 'Priya', 2),
    (103, 'Amit', 1),
    (104, 'Neha', 4);

