-- ============================================
-- SQL FOR DATA ENGINEERING - QUICK REFERENCE GUIDE
-- ============================================
-- SQL Server (T-SQL) Syntax Cheat Sheet
-- Updated: 2026-05-11

-- ============================================
-- 1. BASIC SELECT STATEMENTS
-- ============================================

-- Simple SELECT
SELECT column1, column2 FROM table_name;

-- SELECT with aliases
SELECT FirstName AS "First Name", Salary AS "Annual Salary" FROM Employees;

-- SELECT TOP rows
SELECT TOP 10 * FROM Employees;

-- SELECT DISTINCT
SELECT DISTINCT Department FROM Employees;

-- ============================================
-- 2. FILTERING DATA (WHERE)
-- ============================================

-- Comparison operators
SELECT * FROM Employees WHERE Salary > 50000;
SELECT * FROM Employees WHERE Status = 'Active';
SELECT * FROM Employees WHERE Department <> 'IT';

-- Logical operators
SELECT * FROM Employees WHERE Department = 'Sales' AND Salary > 60000;
SELECT * FROM Employees WHERE Department = 'Sales' OR Department = 'IT';
SELECT * FROM Employees WHERE NOT Department = 'HR';

-- IN operator
SELECT * FROM Employees WHERE Department IN ('Sales', 'IT', 'HR');

-- BETWEEN
SELECT * FROM Employees WHERE Salary BETWEEN 40000 AND 80000;

-- LIKE (pattern matching)
SELECT * FROM Employees WHERE FirstName LIKE 'J%';      -- Starts with J
SELECT * FROM Employees WHERE FirstName LIKE '%son';    -- Ends with son
SELECT * FROM Employees WHERE Email LIKE '%@gmail.com'; -- Contains pattern

-- NULL checks
SELECT * FROM Employees WHERE PhoneNumber IS NULL;
SELECT * FROM Employees WHERE PhoneNumber IS NOT NULL;

-- ============================================
-- 3. JOINS
-- ============================================

-- INNER JOIN (only matching records)
SELECT E.FirstName, D.DepartmentName 
FROM Employees E 
INNER JOIN Departments D ON E.DepartmentID = D.DepartmentID;

-- LEFT JOIN (all left + matching right)
SELECT E.FirstName, D.DepartmentName 
FROM Employees E 
LEFT JOIN Departments D ON E.DepartmentID = D.DepartmentID;

-- RIGHT JOIN (matching left + all right)
SELECT E.FirstName, D.DepartmentName 
FROM Employees E 
RIGHT JOIN Departments D ON E.DepartmentID = D.DepartmentID;

-- FULL OUTER JOIN (all from both)
SELECT E.FirstName, D.DepartmentName 
FROM Employees E 
FULL OUTER JOIN Departments D ON E.DepartmentID = D.DepartmentID;

-- Multiple JOINs
SELECT E.FirstName, D.DepartmentName, S.SalaryAmount 
FROM Employees E 
INNER JOIN Departments D ON E.DepartmentID = D.DepartmentID 
INNER JOIN Salaries S ON E.EmployeeID = S.EmployeeID;

-- Self JOIN (hierarchical data)
SELECT E.FirstName AS Employee, M.FirstName AS Manager 
FROM Employees E 
LEFT JOIN Employees M ON E.ManagerID = M.EmployeeID;

-- ============================================
-- 4. AGGREGATION FUNCTIONS
-- ============================================

-- COUNT (number of rows)
SELECT COUNT(*) AS TotalEmployees FROM Employees;
SELECT COUNT(DISTINCT Department) AS DepartmentCount FROM Employees;

-- SUM (total)
SELECT SUM(Salary) AS TotalSalary FROM Employees;

-- AVG (average)
SELECT AVG(Salary) AS AverageSalary FROM Employees;

-- MIN / MAX (minimum / maximum)
SELECT MIN(Salary) AS MinSalary, MAX(Salary) AS MaxSalary FROM Employees;

-- ============================================
-- 5. GROUP BY & HAVING
-- ============================================

-- GROUP BY
SELECT Department, COUNT(*) AS EmployeeCount 
FROM Employees 
GROUP BY Department;

-- GROUP BY with aggregations
SELECT Department, 
       COUNT(*) AS EmployeeCount, 
       AVG(Salary) AS AvgSalary, 
       SUM(Salary) AS TotalSalary 
FROM Employees 
GROUP BY Department;

-- HAVING (filter after GROUP BY)
SELECT Department, COUNT(*) AS EmployeeCount 
FROM Employees 
GROUP BY Department 
HAVING COUNT(*) > 5;

-- GROUP BY multiple columns
SELECT Department, JobTitle, COUNT(*) AS Count 
FROM Employees 
GROUP BY Department, JobTitle;

-- ============================================
-- 6. ORDERING RESULTS
-- ============================================

-- ORDER BY ascending (default)
SELECT * FROM Employees ORDER BY LastName;

-- ORDER BY descending
SELECT * FROM Employees ORDER BY Salary DESC;

-- Multiple ORDER BY
SELECT * FROM Employees ORDER BY Department, Salary DESC;

-- ============================================
-- 7. SUBQUERIES
-- ============================================

-- Subquery in WHERE
SELECT * FROM Employees WHERE Salary > (SELECT AVG(Salary) FROM Employees);

-- Subquery with IN
SELECT * FROM Employees 
WHERE DepartmentID IN (SELECT DepartmentID FROM Departments WHERE Name LIKE '%Sales%');

-- Subquery in SELECT
SELECT FirstName, 
       (SELECT AVG(Salary) FROM Employees) AS CompanyAverage 
FROM Employees;

-- Correlated subquery
SELECT E1.* FROM Employees E1 
WHERE E1.Salary > (SELECT AVG(E2.Salary) FROM Employees E2 WHERE E2.Department = E1.Department);

-- EXISTS / NOT EXISTS
SELECT * FROM Departments D 
WHERE EXISTS (SELECT 1 FROM Employees E WHERE E.DepartmentID = D.DepartmentID);

-- ============================================
-- 8. COMMON TABLE EXPRESSIONS (CTEs)
-- ============================================

-- Basic CTE
WITH HighSalaries AS (
    SELECT * FROM Employees WHERE Salary > 80000
)
SELECT * FROM HighSalaries;

-- Multiple CTEs
WITH HighSalaries AS (
    SELECT * FROM Employees WHERE Salary > 80000
),
RecentHires AS (
    SELECT * FROM Employees WHERE HireDate > '2022-01-01'
)
SELECT * FROM HighSalaries UNION ALL SELECT * FROM RecentHires;

-- Recursive CTE (hierarchy)
WITH OrgChart AS (
    SELECT EmployeeID, FirstName, ManagerID, 0 AS Level 
    FROM Employees WHERE ManagerID IS NULL
    
    UNION ALL
    
    SELECT E.EmployeeID, E.FirstName, E.ManagerID, OC.Level + 1 
    FROM Employees E 
    INNER JOIN OrgChart OC ON E.ManagerID = OC.EmployeeID
)
SELECT * FROM OrgChart;

-- ============================================
-- 9. WINDOW FUNCTIONS
-- ============================================

-- ROW_NUMBER - Unique sequential number
SELECT FirstName, Salary,
       ROW_NUMBER() OVER (ORDER BY Salary DESC) AS RankNum 
FROM Employees;

-- RANK - With ties
SELECT FirstName, Salary,
       RANK() OVER (ORDER BY Salary DESC) AS Rank 
FROM Employees;

-- DENSE_RANK - Without gaps
SELECT FirstName, Salary,
       DENSE_RANK() OVER (ORDER BY Salary DESC) AS DenseRank 
FROM Employees;

-- PARTITION BY - Window functions within groups
SELECT FirstName, Department, Salary,
       RANK() OVER (PARTITION BY Department ORDER BY Salary DESC) AS DeptRank 
FROM Employees;

-- Running total
SELECT FirstName, Salary,
       SUM(Salary) OVER (ORDER BY HireDate ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS RunningTotal 
FROM Employees;

-- LAG / LEAD - Previous/Next values
SELECT FirstName, Salary,
       LAG(Salary) OVER (ORDER BY HireDate) AS PrevSalary,
       LEAD(Salary) OVER (ORDER BY HireDate) AS NextSalary 
FROM Employees;

-- ============================================
-- 10. STRING FUNCTIONS (SQL Server)
-- ============================================

-- UPPER / LOWER
SELECT UPPER(FirstName) AS UpperCase FROM Employees;
SELECT LOWER(FirstName) AS LowerCase FROM Employees;

-- LEN - String length
SELECT FirstName, LEN(FirstName) AS NameLength FROM Employees;

-- SUBSTRING
SELECT SUBSTRING(FirstName, 1, 3) AS FirstThree FROM Employees;

-- CHARINDEX - Find position
SELECT CHARINDEX('@', Email) AS AtPosition FROM Employees;

-- REPLACE
SELECT REPLACE(Email, '@old.com', '@new.com') AS NewEmail FROM Employees;

-- CONCAT / String concatenation
SELECT CONCAT(FirstName, ' ', LastName) AS FullName FROM Employees;
SELECT FirstName + ' ' + LastName AS FullName FROM Employees;

-- TRIM - Remove spaces
SELECT TRIM(FirstName) AS TrimmedName FROM Employees;

-- ============================================
-- 11. DATE/TIME FUNCTIONS
-- ============================================

-- GETDATE() - Current date/time
SELECT GETDATE() AS CurrentDateTime;

-- DATEADD - Add to date
SELECT DATEADD(YEAR, 1, HireDate) AS NextAnniversary FROM Employees;
SELECT DATEADD(DAY, 30, OrderDate) AS DueDate FROM Orders;

-- DATEDIFF - Difference between dates
SELECT DATEDIFF(YEAR, HireDate, GETDATE()) AS YearsEmployed FROM Employees;

-- YEAR / MONTH / DAY - Extract parts
SELECT YEAR(HireDate) AS HireYear FROM Employees;
SELECT MONTH(HireDate) AS HireMonth FROM Employees;
SELECT DAY(HireDate) AS HireDay FROM Employees;

-- FORMAT - Format date
SELECT FORMAT(HireDate, 'yyyy-MM-dd') AS FormattedDate FROM Employees;

-- ============================================
-- 12. NUMERIC FUNCTIONS
-- ============================================

-- ABS - Absolute value
SELECT ABS(-100) AS Result;

-- ROUND - Round to decimal places
SELECT ROUND(Salary / 12.0, 2) AS MonthlyPay FROM Employees;

-- CEILING / FLOOR
SELECT CEILING(Salary / 12.0) AS CeilingPay FROM Employees;
SELECT FLOOR(Salary / 12.0) AS FloorPay FROM Employees;

-- POWER - Exponentiation
SELECT POWER(2, 3) AS Result; -- 8

-- SQRT - Square root
SELECT SQRT(100) AS Result; -- 10

-- ============================================
-- 13. CONDITIONAL LOGIC
-- ============================================

-- CASE expression
SELECT FirstName, 
       CASE 
           WHEN Salary > 80000 THEN 'Senior'
           WHEN Salary > 60000 THEN 'Mid-Level'
           ELSE 'Junior'
       END AS Level 
FROM Employees;

-- CASE with multiple conditions
SELECT FirstName,
       CASE 
           WHEN Department = 'Sales' AND Salary > 70000 THEN 'Senior Sales'
           WHEN Department = 'Sales' THEN 'Junior Sales'
           ELSE 'Other'
       END AS Role 
FROM Employees;

-- IIF (Immediate IF)
SELECT FirstName, IIF(Salary > 70000, 'High Earner', 'Standard') AS Category 
FROM Employees;

-- ============================================
-- 14. SET OPERATIONS
-- ============================================

-- UNION (remove duplicates)
SELECT FirstName FROM Employees WHERE Department = 'Sales'
UNION
SELECT FirstName FROM Employees WHERE Department = 'IT';

-- UNION ALL (keep duplicates)
SELECT FirstName FROM Employees WHERE Salary > 80000
UNION ALL
SELECT FirstName FROM Employees WHERE Department = 'IT';

-- INTERSECT (only matching)
SELECT FirstName FROM Employees WHERE Department = 'Sales'
INTERSECT
SELECT FirstName FROM Employees WHERE Salary > 70000;

-- EXCEPT (in first, not in second)
SELECT FirstName FROM Employees WHERE Department = 'IT'
EXCEPT
SELECT FirstName FROM Employees WHERE Salary > 90000;

-- ============================================
-- 15. COMMON PATTERNS FOR DATA ENGINEERING
-- ============================================

-- Find duplicates
SELECT Email, COUNT(*) AS Count 
FROM Employees 
GROUP BY Email 
HAVING COUNT(*) > 1;

-- Find missing values
SELECT COUNT(*) AS MissingPhones 
FROM Employees 
WHERE PhoneNumber IS NULL;

-- Calculate percentages
SELECT Department, 
       COUNT(*) AS Count,
       CAST(COUNT(*) AS FLOAT) / (SELECT COUNT(*) FROM Employees) * 100 AS Percentage 
FROM Employees 
GROUP BY Department;

-- Date range queries
SELECT * FROM Orders 
WHERE OrderDate >= '2025-01-01' AND OrderDate < '2026-01-01';

-- Data profiling
SELECT 
    COUNT(*) AS TotalRows,
    COUNT(DISTINCT Department) AS UniqueDeptos,
    MIN(Salary) AS MinSalary,
    MAX(Salary) AS MaxSalary,
    AVG(Salary) AS AvgSalary
FROM Employees;

-- Top N per group (top 3 earners per department)
WITH RankedEmps AS (
    SELECT *, RANK() OVER (PARTITION BY Department ORDER BY Salary DESC) AS Rank 
    FROM Employees
)
SELECT * FROM RankedEmps WHERE Rank <= 3;

-- ============================================
-- TIPS & BEST PRACTICES
-- ============================================

-- 1. Always use aliases for tables in JOINs
-- 2. Use meaningful column and table aliases
-- 3. Filter early with WHERE before JOINs when possible
-- 4. Use CTEs for complex queries to improve readability
-- 5. Index commonly filtered columns
-- 6. Use TOP for testing queries first
-- 7. Avoid SELECT * in production (specify columns)
-- 8. Use NOLOCK hint if reading non-critical data
-- 9. Comment complex logic
-- 10. Test queries with EXPLAIN PLAN for performance
