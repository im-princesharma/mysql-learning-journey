-- ==================================================
-- Title   : Normalization Forms Comparison
-- Purpose : Compare 1NF, 2NF and 3NF.
-- Database: MySQL 8.0+
-- ==================================================

USE CollegeDB;

-- 1NF: Atomic values, no repeating groups.
DROP TABLE IF EXISTS NF1_StudentCourses;

CREATE TABLE NF1_StudentCourses (
    StudentID INT,
    StudentName VARCHAR(50) NOT NULL,
    CourseID INT,
    CourseName VARCHAR(50) NOT NULL,
    PRIMARY KEY (StudentID, CourseID)
);

INSERT INTO NF1_StudentCourses VALUES
(1, 'Amit', 101, 'MySQL'),
(1, 'Amit', 102, 'Python'),
(2, 'Karan', 101, 'MySQL');

-- 2NF: Remove partial dependencies.
DROP TABLE IF EXISTS NF2_Enrollments;
DROP TABLE IF EXISTS NF2_Courses;
DROP TABLE IF EXISTS NF2_Students;

CREATE TABLE NF2_Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50) NOT NULL
);

CREATE TABLE NF2_Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50) NOT NULL
);

CREATE TABLE NF2_Enrollments (
    StudentID INT,
    CourseID INT,
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES NF2_Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES NF2_Courses(CourseID)
);

INSERT INTO NF2_Students VALUES
(1, 'Amit'),
(2, 'Karan');

INSERT INTO NF2_Courses VALUES
(101, 'MySQL'),
(102, 'Python');

INSERT INTO NF2_Enrollments VALUES
(1, 101),
(1, 102),
(2, 101);

-- 3NF: Remove transitive dependencies.
DROP TABLE IF EXISTS NF3_Employees;
DROP TABLE IF EXISTS NF3_Departments;

CREATE TABLE NF3_Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL
);

CREATE TABLE NF3_Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50) NOT NULL,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES NF3_Departments(DepartmentID)
);

INSERT INTO NF3_Departments VALUES
(1, 'IT'),
(2, 'HR');

INSERT INTO NF3_Employees VALUES
(101, 'Amit', 1),
(102, 'Karan', 1),
(103, 'Neha', 2);

-- Verify 3NF employee records.
SELECT
    e.EmployeeID,
    e.EmployeeName,
    d.DepartmentName
FROM NF3_Employees e
JOIN NF3_Departments d
    ON e.DepartmentID = d.DepartmentID;

-- Verify course enrollment counts.
SELECT
    c.CourseName,
    COUNT(e.StudentID) AS TotalStudents
FROM NF2_Courses c
LEFT JOIN NF2_Enrollments e
    ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName;
