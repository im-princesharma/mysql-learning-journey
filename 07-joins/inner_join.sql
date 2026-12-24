
-- ==================================================
-- File: inner_join.sql
-- Topic: INNER JOIN
-- Purpose: Return only matching records.
-- Prerequisite: Run setup_join_tables.sql first.
-- ==================================================

USE CollegeDB;

SELECT
    S.Student_ID,
    S.Name,
    D.Department_Name
FROM JoinStudent AS S
INNER JOIN JoinDepartment AS D
    ON S.Department_ID = D.Department_ID;
