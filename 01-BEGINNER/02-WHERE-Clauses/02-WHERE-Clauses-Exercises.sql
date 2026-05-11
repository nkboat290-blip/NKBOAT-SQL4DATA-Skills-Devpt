-- ============================================
-- BEGINNER: WHERE CLAUSES
-- ============================================
-- Objective: Learn how to filter data
-- Difficulty: ⭐ Beginner
-- Time: 30 minutes

-- Exercise 1: Simple WHERE condition
-- TODO: Select all employees with salary greater than 50000
-- HINT: Use WHERE Salary > 50000


-- Exercise 2: WHERE with text comparison
-- TODO: Select all employees from the 'Sales' department
-- HINT: Use WHERE Department = 'Sales'


-- Exercise 3: WHERE with AND operator
-- TODO: Select employees from Sales dept with salary > 60000
-- HINT: Use WHERE Department = 'Sales' AND Salary > 60000


-- Exercise 4: WHERE with OR operator
-- TODO: Select employees who are in Sales OR IT department
-- HINT: Use WHERE Department = 'Sales' OR Department = 'IT'


-- Exercise 5: WHERE with IN operator
-- TODO: Select employees in Marketing, HR, or Finance departments
-- HINT: Use WHERE Department IN ('Marketing', 'HR', 'Finance')


-- Exercise 6: WHERE with BETWEEN
-- TODO: Select employees with salary between 40000 and 80000
-- HINT: Use WHERE Salary BETWEEN 40000 AND 80000


-- Exercise 7: WHERE with LIKE (pattern matching)
-- TODO: Select employees whose first name starts with 'J'
-- HINT: Use WHERE FirstName LIKE 'J%'


-- Exercise 8: WHERE with NOT NULL
-- TODO: Select all employees who have a phone number (not null)
-- HINT: Use WHERE PhoneNumber IS NOT NULL


-- SAMPLE SOLUTION (Uncomment to see):
/*
-- Exercise 1 Solution
SELECT * FROM Employees WHERE Salary > 50000;

-- Exercise 2 Solution
SELECT * FROM Employees WHERE Department = 'Sales';

-- Exercise 3 Solution
SELECT * FROM Employees WHERE Department = 'Sales' AND Salary > 60000;

-- Exercise 4 Solution
SELECT * FROM Employees WHERE Department = 'Sales' OR Department = 'IT';

-- Exercise 5 Solution
SELECT * FROM Employees WHERE Department IN ('Marketing', 'HR', 'Finance');

-- Exercise 6 Solution
SELECT * FROM Employees WHERE Salary BETWEEN 40000 AND 80000;

-- Exercise 7 Solution
SELECT * FROM Employees WHERE FirstName LIKE 'J%';

-- Exercise 8 Solution
SELECT * FROM Employees WHERE PhoneNumber IS NOT NULL;
*/

-- ============================================
-- PRACTICE NOTES:
-- ============================================
-- Key Operators:
-- 1. = (equal)
-- 2. <> or != (not equal)
-- 3. > (greater than)
-- 4. < (less than)
-- 5. >= (greater than or equal)
-- 6. <= (less than or equal)
-- 7. AND (both conditions true)
-- 8. OR (at least one condition true)
-- 9. NOT (negates condition)
-- 10. IN (value in list)
-- 11. BETWEEN (range)
-- 12. LIKE (pattern matching)
-- 13. IS NULL / IS NOT NULL

-- LIKE Patterns:
-- '%text' - ends with text
-- 'text%' - starts with text
-- '%text%' - contains text
-- 't_xt' - single character wildcard
