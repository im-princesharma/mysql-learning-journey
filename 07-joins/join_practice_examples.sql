
-- ==================================================
-- File: join_practice_examples.sql
-- Topic: JOIN Practice
-- Purpose: Compare INNER, LEFT, RIGHT and CROSS JOIN.
-- Prerequisite: Run setup_join_tables.sql first.
-- ==================================================

USE CollegeDB;

-- INNER JOIN
SELECT S.Name, D.Department_Name
FROM JoinStudent AS S
INNER JOIN JoinDepartment AS D
    ON S.Department_ID = D.Department_ID;

-- LEFT JOIN
SELECT S.Name, D.Department_Name
FROM JoinStudent AS S
LEFT JOIN JoinDepartment AS D
    ON S.Department_ID = D.Department_ID;

-- RIGHT JOIN
SELECT S.Name, D.Department_Name
FROM JoinStudent AS S
RIGHT JOIN JoinDepartment AS D
    ON S.Department_ID = D.Department_ID;

-- CROSS JOIN
SELECT S.Name, D.Department_Name
FROM JoinStudent AS S
CROSS JOIN JoinDepartment AS D;
