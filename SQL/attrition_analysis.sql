-- STEP 1 
-- CREATE DATABASE hr_analytics;

-- STEP 2
-- USE hr_analytics;

-- STEP 3
-- LOAD THE DATASET

-- STEP4 
-- SELECT COUNT(*) FROM hr_data;

-- STEP 5 ATTRITION COUNT
-- SELECT 
--   Attrition,
--   COUNT(*) AS employee_count
-- FROM hr_data
-- GROUP BY Attrition;


-- STEP 6 FIND THE MAIN REASON 
-- SELECT JobSatisfaction,
--   COUNT(*) AS total_employees,
-- SUM(CASE WHEN Attrition ='Yes' THEN 1 ELSE 0 END) AS attrition_count
-- FROM hr_data
-- GROUP BY JobSatisfaction
-- ORDER BY JobSatisfaction;

-- STEP 7 CHECK OVERTIME vs ATTRITION
-- SELECT 
-- OverTime,
-- COUNT(*) AS total_employees,
-- SUM(CASE WHEN Attrition ='Yes' THEN 1 ELSE 0 END) AS attrition_count
-- FROM hr_data
-- GROUP BY OverTime;

-- STEP 8 YEARS AT COMPANY
-- SELECT 
-- CASE
--   WHEN YearsAtCompany <= 2 THEN '0-2 Years'
--    WHEN YearsAtCompany <= 5 THEN '3-5 Years'
--    WHEN YearsAtCompany <= 10 THEN '6-10 Years'
--    ELSE '10+ Years'
-- END AS tenure_group,
-- COUNT(*) AS total_employees,
-- SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count
-- FROM hr_data
-- GROUP BY tenure_group
-- ORDER BY tenure_group;

-- STEP 9 SALARY
-- SELECT
--   CASE
--       WHEN MonthlyIncome < 3000 THEN 'Low Salary'
--       WHEN MonthlyIncome BETWEEN 3000 AND 7000 THEN 'Medium Salary'
--       ELSE 'High Salary'
-- END AS salary_group,
--    COUNT(*) AS total_employees,
--    SUM(CASE WHEN Attrition ='Yes' THEN 1 ELSE 0 END) AS attrition_count
-- FROM hr_data
-- GROUP BY salary_group;

-- STEP 10 DEPARTMENT-WISE ATTRITION
-- SELECT 
-- Department,
-- COUNT(*) AS total_employees,
-- SUM(CASE WHEN Attrition ='Yes' THEN 1 ELSE 0 END) AS attrition_count
-- FROM hr_data
-- GROUP BY Department;

-- STEP 11 JOB SATISFACTION INSIDE SALES
-- SELECT
--    JobSatisfaction,
--    COUNT(*) AS total_employees,
--    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count
-- FROM hr_data
-- WHERE Department = 'Sales'
-- GROUP BY JobSatisfaction
-- ORDER BY JobSatisfaction;

-- Step 11: OverTime vs Attrition (Sales only)
-- SELECT
--    OverTime,
--    COUNT(*) AS total_employees,
--    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count
-- FROM hr_data
-- WHERE Department = 'Sales'
-- GROUP BY OverTime;


-- Step 12: Years at Company vs Attrition (Sales only)
SELECT
    CASE
        WHEN YearsAtCompany <= 2 THEN '0-2 Years'
        WHEN YearsAtCompany <= 5 THEN '3-5 Years'
        WHEN YearsAtCompany <= 10 THEN '6-10 Years'
        ELSE '10+ Years'
    END AS tenure_group,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count
FROM hr_data
WHERE Department = 'Sales'
GROUP BY tenure_group
ORDER BY tenure_group;

