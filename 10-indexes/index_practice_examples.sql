-- ==================================================
-- Title   : Index Practice Examples
-- Purpose : Demonstrate practical index usage.
-- ==================================================

USE CollegeDB;

CREATE INDEX idx_department
ON IndexStaff(Department);

CREATE INDEX idx_salary
ON IndexStaff(Salary);

SHOW INDEX FROM IndexStaff;

EXPLAIN
SELECT * FROM IndexStaff
WHERE Department = 'IT';

EXPLAIN
SELECT * FROM IndexStaff
WHERE Salary > 50000;

SELECT * FROM IndexStaff
WHERE Department = 'IT';

SELECT * FROM IndexStaff
WHERE Salary > 50000;

SELECT * FROM IndexStaff
ORDER BY Salary DESC;

SELECT Department, COUNT(*) AS EmployeeCount
FROM IndexStaff
GROUP BY Department;

SELECT AVG(Salary) AS AverageSalary FROM IndexStaff;
SELECT MAX(Salary) AS HighestSalary FROM IndexStaff;
SELECT MIN(Salary) AS LowestSalary FROM IndexStaff;
