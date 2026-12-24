-- ==================================================
-- Title   : Create Index
-- Purpose : Create and inspect an index.
-- ==================================================

USE CollegeDB;

CREATE INDEX idx_employee_name
ON IndexStaff(EmployeeName);

SHOW INDEX FROM IndexStaff;

EXPLAIN
SELECT *
FROM IndexStaff
WHERE EmployeeName = 'Rahul';

SELECT *
FROM IndexStaff
WHERE EmployeeName = 'Rahul';
