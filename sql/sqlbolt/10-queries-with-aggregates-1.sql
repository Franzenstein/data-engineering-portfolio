-- SQLBolt Lesson 10: Queries with aggregates (Pt. 1)
-- Completed: 2026-12-01

-- Selects all columns from the employees table
SELECT * 
FROM employees;

-- Find the longest time that an employee has been at the studio
SELECT MAX(Years_employed) 
FROM employees;

-- For each role, find the average number of years employed by employees in that role
SELECT Role, AVG(Years_employed) AS AVG_years_employed 
FROM employees
GROUP BY Role;

-- Find the total number of employee years worked in each building
SELECT building, SUM(Years_employed) AS SUM_years_employed 
FROM employees
GROUP BY building;
