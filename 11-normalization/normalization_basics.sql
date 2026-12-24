-- ==================================================
-- Title   : Normalization Basics
-- Purpose : Understand 1NF, 2NF and 3NF.
-- Database: MySQL 8.0+
-- ==================================================

USE CollegeDB;

-- 1NF: Each column must contain atomic values.
DROP TABLE IF EXISTS NormalizedStudentCourses;

CREATE TABLE NormalizedStudentCourses (
    StudentID INT,
    StudentName VARCHAR(50),
    CourseID INT,
    CourseName VARCHAR(50),
    PRIMARY KEY (StudentID, CourseID)
);

INSERT INTO NormalizedStudentCourses VALUES
(1, 'Rahul', 101, 'MySQL'),
(1, 'Rahul', 102, 'Python'),
(2, 'Priya', 101, 'MySQL');

SELECT * FROM NormalizedStudentCourses;

-- 2NF: Remove partial dependencies.
-- StudentName depends only on StudentID.
-- CourseName depends only on CourseID.

DROP TABLE IF EXISTS Enrollment;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS Students;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50) NOT NULL
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50) NOT NULL
);

CREATE TABLE Enrollment (
    StudentID INT,
    CourseID INT,
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Students VALUES
(1, 'Rahul'),
(2, 'Priya');

INSERT INTO Courses VALUES
(101, 'MySQL'),
(102, 'Python');

INSERT INTO Enrollment VALUES
(1, 101),
(1, 102),
(2, 101);

SELECT
    s.StudentName,
    c.CourseName
FROM Enrollment e
JOIN Students s ON e.StudentID = s.StudentID
JOIN Courses c ON e.CourseID = c.CourseID;

-- 3NF: Remove transitive dependencies.
-- DepartmentName depends on DepartmentID,
-- not directly on EmployeeID.

DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Departments;

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50) NOT NULL,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID)
        REFERENCES Departments(DepartmentID)
);

INSERT INTO Departments VALUES
(1, 'IT'),
(2, 'HR');

INSERT INTO Employees VALUES
(101, 'Amit', 1),
(102, 'Neha', 2),
(103, 'Karan', 1);

SELECT
    e.EmployeeID,
    e.EmployeeName,
    d.DepartmentName
FROM Employees e
JOIN Departments d
    ON e.DepartmentID = d.DepartmentID;
