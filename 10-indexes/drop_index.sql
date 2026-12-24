-- ==================================================
-- Title   : Drop Index
-- Purpose : Demonstrate removing an index.
-- ==================================================

USE CollegeDB;

CREATE INDEX idx_salary
ON IndexStaff(Salary);

SHOW INDEX FROM IndexStaff;

DROP INDEX idx_salary ON IndexStaff;

SHOW INDEX FROM IndexStaff;
