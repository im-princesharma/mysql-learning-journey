
-- ==================================================
-- File: right_join.sql
-- Topic: RIGHT JOIN
-- Purpose: Return all departments and matching students.
-- Prerequisite: Run setup_join_tables.sql first.
-- ==================================================

USE CollegeDB;

SELECT
    S.Student_ID,
    S.Name,
    D.Department_Name
FROM JoinStudent AS S
RIGHT JOIN JoinDepartment AS D
    ON S.Department_ID = D.Department_ID;
