-- SQLBolt Lesson 8: A short note on NULLs
-- Completed: 2026-11-30

-- Selects all columns from the employees table
SELECT * 
FROM employees;

-- Find the name and role of all employees who have not been assigned to a building
SELECT role, name
FROM employees
WHERE Building IS NULL;

-- Find the names of the buildings that hold no employees
SELECT building_name
FROM Buildings
LEFT JOIN employees 
    ON employees.building = buildings.building_name
WHERE Building IS NULL;