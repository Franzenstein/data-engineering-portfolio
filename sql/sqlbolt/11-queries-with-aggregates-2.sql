-- SQLBolt Lesson 11: Queries with aggregates (Pt. 2)
-- Completed: 2026-12-01

-- Selects all columns from the employees table
SELECT * 
FROM employees;

-- Find the number of Artists in the studio (without a HAVING clause) 
SELECT Role, COUNT(Role)
FROM employees
WHERE role LIKE "Artist";

-- Find the number of Employees of each role in the studio
SELECT Role, COUNT(Role) AS Number_of_employees
FROM employees
GROUP BY Role;

-- Find the total number of years employed by all Engineers
SELECT Role, SUM(years_employed)
FROM employees
GROUP BY Role
HAVING Role LIKE "Engineer";