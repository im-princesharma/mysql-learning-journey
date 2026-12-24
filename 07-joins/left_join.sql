
-- ==================================================
-- File: left_join.sql
-- Topic: LEFT JOIN
-- Purpose: Return all students and matching departments.
-- Prerequisite: Run setup_join_tables.sql first.
-- ==================================================

USE CollegeDB;

SELECT
    S.Student_ID,
    S.Name,
    D.Department_Name
FROM JoinStudent AS S
LEFT JOIN JoinDepartment AS D
    ON S.Department_ID = D.Department_ID;
