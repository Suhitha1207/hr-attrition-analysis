-- HR Attrition Analysis (IBM HR Analytics Employee Attrition dataset)
-- Table: employees  (load data/hr_attrition_clean.csv into a table with this name)
-- Written in standard SQL. Tested in SQLite, and also works in MySQL and PostgreSQL.

-- 0. Data checks -------------------------------------------------------------
-- Row count and unique employee IDs (both should be 1470)
SELECT COUNT(*) AS total_rows,
       COUNT(DISTINCT EmployeeNumber) AS unique_employees
FROM employees;

-- Overall attrition
SELECT COUNT(*) AS employees,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS attrition_pct
FROM employees;

-- Q1. Which department loses the most people? -------------------------------
SELECT Department,
       COUNT(*) AS employees,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS attrition_pct
FROM employees
GROUP BY Department
ORDER BY attrition_pct DESC;

-- Q2. Does overtime affect attrition? ---------------------------------------
SELECT OverTime,
       COUNT(*) AS employees,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS attrition_pct
FROM employees
GROUP BY OverTime
ORDER BY attrition_pct DESC;

-- Q3. Do lower-paid employees leave more? (monthly income bands) -----------
SELECT CASE
         WHEN MonthlyIncome < 3000  THEN '1. Under 3k'
         WHEN MonthlyIncome < 6000  THEN '2. 3k-6k'
         WHEN MonthlyIncome < 10000 THEN '3. 6k-10k'
         ELSE '4. 10k+'
       END AS income_band,
       COUNT(*) AS employees,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS attrition_pct
FROM employees
GROUP BY income_band
ORDER BY income_band;

-- Q4. When do people leave? (years at company) ------------------------------
SELECT CASE
         WHEN YearsAtCompany <= 2  THEN '1. 0-2 yrs'
         WHEN YearsAtCompany <= 5  THEN '2. 3-5 yrs'
         WHEN YearsAtCompany <= 10 THEN '3. 6-10 yrs'
         ELSE '4. 10+ yrs'
       END AS tenure_band,
       COUNT(*) AS employees,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS attrition_pct
FROM employees
GROUP BY tenure_band
ORDER BY tenure_band;

-- Q5. Does job satisfaction matter? (1 = Low ... 4 = Very High) -------------
SELECT JobSatisfaction,
       COUNT(*) AS employees,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS attrition_pct
FROM employees
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;

-- Extra: job roles with the highest attrition -------------------------------
SELECT JobRole,
       COUNT(*) AS employees,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS attrition_pct
FROM employees
GROUP BY JobRole
ORDER BY attrition_pct DESC;

-- Extra: overtime AND first two years together ------------------------------
SELECT OverTime,
       CASE WHEN YearsAtCompany <= 2 THEN 'First 2 years' ELSE 'More than 2 years' END AS tenure_group,
       COUNT(*) AS employees,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS attrition_pct
FROM employees
GROUP BY OverTime, tenure_group
ORDER BY attrition_pct DESC;
