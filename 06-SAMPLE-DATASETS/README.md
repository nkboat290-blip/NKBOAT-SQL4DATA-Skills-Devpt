-- ============================================
-- SAMPLE DATASETS FOR PRACTICE
-- ============================================
-- This folder contains sample SQL Server datasets
-- Use these to practice your SQL skills

-- AVAILABLE DATASETS:

-- 1. EMPLOYEES & DEPARTMENTS
-- Tables: Employees, Departments, Salaries, EmployeeHistory
-- Use for: JOINs, aggregations, window functions, hierarchies
-- Records: ~1000 employees, 10 departments

-- 2. E-COMMERCE
-- Tables: Customers, Orders, OrderItems, Products, Categories
-- Use for: Multi-table analysis, business metrics, cohort analysis
-- Records: ~500 customers, ~5000 orders

-- 3. SALES & REGION
-- Tables: Regions, SalesReps, Customers, Orders, OrderDetails
-- Use for: Sales analysis, territory performance, forecasting
-- Records: ~100 regions, ~200 sales reps, ~10000 orders

-- 4. TIME-SERIES DATA
-- Tables: DailySales, HourlyMetrics, MonthlyRevenue
-- Use for: Trend analysis, time-based aggregations, moving averages
-- Records: ~1000 daily records, ~24000 hourly records

-- 5. HOSPITAL / HEALTHCARE
-- Tables: Patients, Doctors, Appointments, Treatments, Prescriptions
-- Use for: Complex relationships, temporal analysis, quality metrics
-- Records: ~5000 patients, ~100 doctors, ~50000 appointments

-- LOCATION: Each dataset folder contains:
-- - schema.sql (CREATE TABLE statements)
-- - sample_data.sql (INSERT statements)
-- - data_dictionary.md (column descriptions)
-- - sample_queries.sql (example usage)

-- HOW TO USE:
-- 1. Choose a dataset
-- 2. Run schema.sql to create tables
-- 3. Run sample_data.sql to load data
-- 4. Run sample_queries.sql to see examples
-- 5. Write your own queries

-- INSTALLATION INSTRUCTIONS:

-- Option 1: Direct Script Execution
-- - Open SQL Server Management Studio
-- - Open schema.sql from desired dataset folder
-- - Execute (F5)
-- - Open sample_data.sql
-- - Execute

-- Option 2: Command Line
-- sqlcmd -S localhost -U sa -P yourpassword -i schema.sql
-- sqlcmd -S localhost -U sa -P yourpassword -i sample_data.sql

-- DATASET DETAILS:

-- Dataset 1: Employees & Departments
-- Best for: Learning basic queries, JOINs, aggregations
-- Complexity: Beginner to Intermediate
-- Tables: 4
-- Total Records: ~2000

-- Dataset 2: E-Commerce
-- Best for: Real-world analytics, multi-table analysis
-- Complexity: Intermediate to Advanced
-- Tables: 5
-- Total Records: ~16000

-- Dataset 3: Sales & Region
-- Best for: Business metrics, territory analysis
-- Complexity: Intermediate
-- Tables: 4
-- Total Records: ~10300

-- Dataset 4: Time-Series
-- Best for: Trend analysis, time-based queries
-- Complexity: Intermediate to Advanced
-- Tables: 3
-- Total Records: ~25000

-- Dataset 5: Healthcare
-- Best for: Complex relationships, temporal queries
-- Complexity: Advanced
-- Tables: 5
-- Total Records: ~55000

-- RECOMMENDATIONS:

-- For Beginners:
-- 1. Start with Employees & Departments
-- 2. Move to E-Commerce
-- 3. Try Sales & Region

-- For Intermediate:
-- 1. E-Commerce (advanced queries)
-- 2. Healthcare (complex relationships)
-- 3. Time-Series (temporal analysis)

-- For Advanced:
-- 1. Healthcare (full analysis)
-- 2. Time-Series (optimization)
-- 3. Custom combinations of datasets

-- TIPS:
-- - Always explore schema first
-- - Start with simple queries
-- - Use provided sample queries as reference
-- - Don't modify original data initially
-- - Create backups for practice
-- - Try to solve business questions first
