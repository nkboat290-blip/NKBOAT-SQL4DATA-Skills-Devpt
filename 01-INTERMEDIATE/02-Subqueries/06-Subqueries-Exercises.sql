-- ============================================
-- INTERMEDIATE: SUBQUERIES
-- ============================================
-- Objective: Learn nested query techniques
-- Difficulty: ⭐⭐ Intermediate
-- Time: 50 minutes

-- Exercise 1: Subquery in WHERE clause
-- TODO: Find employees with salary higher than average salary
-- HINT: Use WHERE Salary > (SELECT AVG(Salary) FROM Employees)


-- Exercise 2: Subquery with IN operator
-- TODO: Find employees in departments that have 'Sales' in name
-- HINT: Use WHERE DepartmentID IN (SELECT DepartmentID FROM Departments WHERE...)


-- Exercise 3: Subquery in SELECT clause
-- TODO: Show each employee with their salary and company average
-- HINT: SELECT Salary, (SELECT AVG(Salary) FROM Employees) as CompanyAvg


-- Exercise 4: Correlated subquery
-- TODO: Find employees earning more than their department average
-- HINT: Compare Salary to (SELECT AVG(Salary) FROM Employees E2 WHERE E2.DepartmentID = E1.DepartmentID)


-- Exercise 5: Subquery with EXISTS
-- TODO: Find departments that have at least one employee
-- HINT: Use WHERE EXISTS (SELECT 1 FROM Employees WHERE DepartmentID = Departments.DepartmentID)


-- Exercise 6: Subquery with NOT EXISTS
-- TODO: Find departments with no employees
-- HINT: Use WHERE NOT EXISTS


-- Exercise 7: Subquery returning multiple rows
-- TODO: Find products purchased by customers in specific cities
-- HINT: WHERE CustomerID IN (SELECT CustomerID FROM Customers WHERE City IN ('NYC', 'LA'))


-- SAMPLE SOLUTION (Uncomment to see):
/*
-- Exercise 1 Solution
SELECT FirstName, LastName, Salary 
FROM Employees 
WHERE Salary > (SELECT AVG(Salary) FROM Employees);

-- Exercise 2 Solution
SELECT FirstName, LastName 
FROM Employees 
WHERE DepartmentID IN (
    SELECT DepartmentID 
    FROM Departments 
    WHERE DepartmentName LIKE '%Sales%'
);

-- Exercise 3 Solution
SELECT FirstName, Salary, 
       (SELECT AVG(Salary) FROM Employees) as CompanyAverage 
FROM Employees;

-- Exercise 4 Solution
SELECT E1.FirstName, E1.Salary, E1.DepartmentID 
FROM Employees E1 
WHERE E1.Salary > (
    SELECT AVG(E2.Salary) 
    FROM Employees E2 
    WHERE E2.DepartmentID = E1.DepartmentID
);

-- Exercise 5 Solution
SELECT DepartmentName 
FROM Departments 
WHERE EXISTS (
    SELECT 1 
    FROM Employees 
    WHERE Departments.DepartmentID = Employees.DepartmentID
);

-- Exercise 6 Solution
SELECT DepartmentName 
FROM Departments 
WHERE NOT EXISTS (
    SELECT 1 
    FROM Employees 
    WHERE Departments.DepartmentID = Employees.DepartmentID
);

-- Exercise 7 Solution
SELECT ProductName 
FROM Products 
WHERE CustomerID IN (
    SELECT CustomerID 
    FROM Customers 
    WHERE City IN ('NYC', 'LA')
);
*/

-- ============================================
-- PRACTICE NOTES:
-- ============================================
-- Subquery Types:
-- 1. Scalar subquery - Returns single value
-- 2. Row subquery - Returns single row
-- 3. Table subquery - Returns multiple rows/columns
-- 4. Correlated subquery - References outer query

-- Performance Considerations:
-- - Subqueries can be slower than JOINs
-- - Consider using JOINs instead of subqueries
-- - EXISTS is often faster than IN for large datasets
-- - Use subqueries for complex logic clarity

-- Common Patterns:
-- - WHERE column IN (subquery)
-- - WHERE column > (subquery)
-- - WHERE EXISTS (subquery)
-- - SELECT (subquery) - in SELECT clause
