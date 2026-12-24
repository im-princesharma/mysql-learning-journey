-- ==================================================
-- Title   : Database Normalization Anomalies
-- Purpose : Understand insertion, update and deletion anomalies.
-- Database: MySQL 8.0+
-- ==================================================

USE CollegeDB;

DROP TABLE IF EXISTS AnomalyStudentCourses;

CREATE TABLE AnomalyStudentCourses (
    StudentID INT,
    StudentName VARCHAR(50),
    CourseID INT,
    CourseName VARCHAR(50),
    InstructorName VARCHAR(50),
    PRIMARY KEY (StudentID, CourseID)
);

INSERT INTO AnomalyStudentCourses VALUES
(1, 'Amit', 101, 'MySQL', 'Mr Sharma'),
(2, 'Karan', 101, 'MySQL', 'Mr Sharma'),
(3, 'Neha', 102, 'Python', 'Ms Verma');

-- View the original data.
SELECT * FROM AnomalyStudentCourses;

-- UPDATE ANOMALY:
-- The instructor name must be changed in multiple rows.
UPDATE AnomalyStudentCourses
SET InstructorName = 'Mr Singh'
WHERE CourseID = 101;

SELECT * FROM AnomalyStudentCourses;

-- INSERT ANOMALY:
-- A course cannot be stored without a student in this table.
-- A separate Courses table solves this limitation.

-- DELETE ANOMALY:
-- Deleting the only student enrolled in Python
-- also removes the only stored record of that course.
DELETE FROM AnomalyStudentCourses
WHERE StudentID = 3;

SELECT * FROM AnomalyStudentCourses;

-- NORMALIZED DESIGN: Store courses independently.
DROP TABLE IF EXISTS AnomalyEnrollments;
DROP TABLE IF EXISTS AnomalyCourses;
DROP TABLE IF EXISTS AnomalyStudents;

CREATE TABLE AnomalyStudents (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50) NOT NULL
);

CREATE TABLE AnomalyCourses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50) NOT NULL,
    InstructorName VARCHAR(50) NOT NULL
);

CREATE TABLE AnomalyEnrollments (
    StudentID INT,
    CourseID INT,
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES AnomalyStudents(StudentID),
    FOREIGN KEY (CourseID) REFERENCES AnomalyCourses(CourseID)
);

INSERT INTO AnomalyStudents VALUES
(1, 'Amit'),
(2, 'Karan'),
(3, 'Neha');

INSERT INTO AnomalyCourses VALUES
(101, 'MySQL', 'Mr Sharma'),
(102, 'Python', 'Ms Verma');

INSERT INTO AnomalyEnrollments VALUES
(1, 101),
(2, 101),
(3, 102);

-- A course can now exist without any enrollment.
INSERT INTO AnomalyCourses VALUES
(103, 'Java', 'Mr Singh');

SELECT * FROM AnomalyCourses;
