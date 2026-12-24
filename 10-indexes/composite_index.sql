-- ==================================================
-- Title   : Composite Index
-- Purpose : Demonstrate indexing multiple columns.
-- ==================================================

USE CollegeDB;

CREATE INDEX idx_department_salary
ON IndexStaff(Department, Salary);

SHOW INDEX FROM IndexStaff;

EXPLAIN
SELECT *
FROM IndexStaff
WHERE Department = 'IT'
AND Salary > 55000;

SELECT *
FROM IndexStaff
WHERE Department = 'IT'
AND Salary > 55000;
