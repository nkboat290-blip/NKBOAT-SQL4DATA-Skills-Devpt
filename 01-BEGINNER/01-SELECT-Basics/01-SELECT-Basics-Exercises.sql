-- ============================================
-- BEGINNER: SELECT BASICS
-- ============================================
-- Objective: Learn basic SELECT statements
-- Difficulty: ⭐ Beginner
-- Time: 30 minutes

-- Exercise 1: Select all columns from a table
-- TODO: Write a query to select all columns from Employees table
-- HINT: Use SELECT * FROM TableName


-- Exercise 2: Select specific columns
-- TODO: Write a query to select FirstName, LastName, and Salary from Employees table
-- Expected Result: Show employee names and their salaries


-- Exercise 3: Select with column aliases
-- TODO: Select FirstName as "First Name", LastName as "Last Name" from Employees
-- HINT: Use AS keyword for aliases


-- Exercise 4: Select with LIMIT (TOP in SQL Server)
-- TODO: Select top 10 employees from the Employees table
-- HINT: Use TOP 10 instead of LIMIT


-- Exercise 5: Select with ORDER BY
-- TODO: Select all employees ordered by salary (highest to lowest)
-- HINT: Use ORDER BY Salary DESC


-- SAMPLE SOLUTION (Uncomment to see):
/*
-- Exercise 1 Solution
SELECT * FROM Employees;

-- Exercise 2 Solution
SELECT FirstName, LastName, Salary FROM Employees;

-- Exercise 3 Solution
SELECT FirstName AS "First Name", LastName AS "Last Name" FROM Employees;

-- Exercise 4 Solution
SELECT TOP 10 * FROM Employees;

-- Exercise 5 Solution
SELECT * FROM Employees ORDER BY Salary DESC;
*/

-- ============================================
-- PRACTICE NOTES:
-- ============================================
-- Key Concepts:
-- 1. SELECT - retrieves data from database
-- 2. FROM - specifies which table to query
-- 3. AS - creates column aliases
-- 4. TOP - limits number of rows (SQL Server specific)
-- 5. ORDER BY - sorts results
-- 6. ASC (ascending) / DESC (descending)

-- Common Mistakes:
-- - Forgetting FROM clause
-- - Incorrect column names
-- - Using LIMIT instead of TOP (SQL Server uses TOP)
