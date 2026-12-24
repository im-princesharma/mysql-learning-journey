-- ==================================================
-- Title   : Unique Index
-- Purpose : Prevent duplicate email addresses.
-- ==================================================

USE CollegeDB;

CREATE UNIQUE INDEX IF NOT EXISTS idx_unique_email
ON IndexUsers(Email);

SHOW INDEX FROM IndexUsers;

SELECT *
FROM IndexUsers
ORDER BY UserID;

-- Duplicate email test (run separately):
-- INSERT INTO IndexUsers
-- VALUES (4, 'Rahul Duplicate', 'rahul@gmail.com');
