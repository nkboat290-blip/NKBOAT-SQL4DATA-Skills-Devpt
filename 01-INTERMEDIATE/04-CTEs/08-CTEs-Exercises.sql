-- ============================================
-- INTERMEDIATE: COMMON TABLE EXPRESSIONS (CTEs)
-- ============================================
-- Objective: Master CTE for readable complex queries
-- Difficulty: ⭐⭐ Intermediate
-- Time: 50 minutes

-- Exercise 1: Basic CTE
-- TODO: Create a CTE for high-paid employees (>60000), then select from it
-- HINT: WITH HighPaid AS (SELECT ...) SELECT * FROM HighPaid


-- Exercise 2: CTE with WHERE filtering
-- TODO: Create CTE for Sales employees, then join with orders
-- HINT: WITH SalesEmployees AS (...)


-- Exercise 3: Multiple CTEs
-- TODO: Create one CTE for high earners, one for recent hires, combine them
-- HINT: WITH CTE1 AS (...), CTE2 AS (...) SELECT ...


-- Exercise 4: CTE with aggregation
-- TODO: Create CTE showing average salary by department, then find above-average departments
-- HINT: WITH DeptAvg AS (SELECT DepartmentID, AVG(Salary) as AvgSal ... GROUP BY ...)


-- Exercise 5: Recursive CTE - Organization hierarchy
-- TODO: Show organizational hierarchy (manager > employee relationships)
-- HINT: Use UNION ALL to join anchor query with recursive query


-- Exercise 6: CTE with RANKING
-- TODO: Create CTE that ranks employees by salary within department, get top 3
-- HINT: WITH RankedEmp AS (SELECT ... RANK() OVER ...) 


-- Exercise 7: CTE used multiple times
-- TODO: Create CTE and reference it multiple times in same query
-- HINT: WITH MyData AS (...) SELECT ... UNION ALL SELECT ...


-- SAMPLE SOLUTION (Uncomment to see):
/*
-- Exercise 1 Solution
WITH HighPaid AS (
    SELECT FirstName, LastName, Salary 
    FROM Employees 
    WHERE Salary > 60000
)
SELECT * FROM HighPaid;

-- Exercise 2 Solution
WITH SalesEmployees AS (
    SELECT E.EmployeeID, E.FirstName 
    FROM Employees E 
    WHERE E.DepartmentID = (SELECT DepartmentID FROM Departments WHERE DepartmentName = 'Sales')
)
SELECT S.FirstName, O.OrderID 
FROM SalesEmployees S 
INNER JOIN Orders O ON S.EmployeeID = O.EmployeeID;

-- Exercise 3 Solution
WITH HighEarners AS (
    SELECT EmployeeID, FirstName, Salary FROM Employees WHERE Salary > 80000
),
RecentHires AS (
    SELECT EmployeeID, FirstName, HireDate FROM Employees WHERE HireDate > '2022-01-01'
)
SELECT * FROM HighEarners 
UNION ALL 
SELECT * FROM RecentHires;

-- Exercise 4 Solution
WITH DeptAverage AS (
    SELECT DepartmentID, AVG(Salary) as AvgSalary 
    FROM Employees 
    GROUP BY DepartmentID
)
SELECT DepartmentID, AvgSalary 
FROM DeptAverage 
WHERE AvgSalary > (SELECT AVG(AvgSalary) FROM DeptAverage);

-- Exercise 5 Solution (Recursive)
WITH OrgHierarchy AS (
    -- Anchor: Top level employees (no manager)
    SELECT EmployeeID, FirstName, ManagerID, 1 as Level 
    FROM Employees 
    WHERE ManagerID IS NULL
    
    UNION ALL
    
    -- Recursive: Employees under managers
    SELECT E.EmployeeID, E.FirstName, E.ManagerID, OH.Level + 1 
    FROM Employees E 
    INNER JOIN OrgHierarchy OH ON E.ManagerID = OH.EmployeeID
)
SELECT * FROM OrgHierarchy;

-- Exercise 6 Solution
WITH RankedEmployees AS (
    SELECT DepartmentID, FirstName, Salary,
           RANK() OVER (PARTITION BY DepartmentID ORDER BY Salary DESC) as SalaryRank 
    FROM Employees
)
SELECT * FROM RankedEmployees 
WHERE SalaryRank <= 3;

-- Exercise 7 Solution
WITH SalaryStats AS (
    SELECT AVG(Salary) as AvgSalary, MIN(Salary) as MinSalary, MAX(Salary) as MaxSalary 
    FROM Employees
)
SELECT 
    (SELECT AvgSalary FROM SalaryStats) as CompanyAverage,
    (SELECT MinSalary FROM SalaryStats) as MinimumSalary,
    (SELECT MaxSalary FROM SalaryStats) as MaximumSalary;
*/

-- ============================================
-- PRACTICE NOTES:
-- ============================================
-- CTE Basics:
-- - WITH clause defines one or more CTEs
-- - Can reference earlier CTEs
-- - Available only in the query they're defined in
-- - More readable than subqueries

-- CTE Syntax:
-- WITH CTE_Name AS (
--     SELECT ...
-- )
-- SELECT * FROM CTE_Name;

-- Multiple CTEs:
-- WITH CTE1 AS (...),
--      CTE2 AS (...)
-- SELECT * FROM CTE1 JOIN CTE2 ...

-- Recursive CTEs:
-- - Anchor member (base case)
-- - UNION ALL
-- - Recursive member (references itself)
-- - Must include termination condition

-- Performance:
-- - CTEs are not indexed
-- - Can improve readability without hurting performance
-- - Often similar performance to subqueries
