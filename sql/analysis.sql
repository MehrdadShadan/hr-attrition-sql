-- HR employee turnover: SQL analysis
-- Table: employees (one row per employee, left = 1 means the employee left)

-- 1. Data check: how many rows, and are there duplicate rows?
SELECT COUNT(*) AS total_rows
FROM employees;

SELECT (SELECT COUNT(*) FROM employees)
     - (SELECT COUNT(*) FROM (SELECT DISTINCT * FROM employees)) AS duplicate_rows;

-- Remove the duplicates: from here on I use this view
DROP VIEW IF EXISTS employees_clean;
CREATE VIEW employees_clean AS
SELECT DISTINCT * FROM employees;

SELECT COUNT(*) AS rows_after_cleaning
FROM employees_clean;

-- 2. Overall turnover rate
SELECT COUNT(*)                         AS employees,
       SUM("left")                      AS employees_left,
       ROUND(100.0 * AVG("left"), 1)    AS turnover_pct
FROM employees_clean;

-- 3. Turnover by department
SELECT department,
       COUNT(*)                         AS employees,
       SUM("left")                      AS employees_left,
       ROUND(100.0 * AVG("left"), 1)    AS turnover_pct
FROM employees_clean
GROUP BY department
ORDER BY turnover_pct DESC;

-- 4. Turnover by salary level
SELECT salary,
       COUNT(*)                         AS employees,
       ROUND(100.0 * AVG("left"), 1)    AS turnover_pct
FROM employees_clean
GROUP BY salary
ORDER BY turnover_pct DESC;

-- 5. Turnover by number of projects
SELECT number_project,
       COUNT(*)                         AS employees,
       ROUND(100.0 * AVG("left"), 1)    AS turnover_pct
FROM employees_clean
GROUP BY number_project
ORDER BY number_project;

-- 6. Workload groups (a full-time month is about 167 hours)
SELECT CASE
           WHEN avg_monthly_hours < 150 THEN '1. under 150 h'
           WHEN avg_monthly_hours < 200 THEN '2. 150-199 h'
           WHEN avg_monthly_hours < 250 THEN '3. 200-249 h'
           ELSE '4. 250+ h'
       END                              AS hours_group,
       COUNT(*)                         AS employees,
       ROUND(100.0 * AVG("left"), 1)    AS turnover_pct
FROM employees_clean
GROUP BY hours_group
ORDER BY hours_group;

-- 7. Stayed vs. left: average satisfaction, hours and evaluation
SELECT CASE WHEN "left" = 1 THEN 'left' ELSE 'stayed' END AS status,
       ROUND(AVG(satisfaction_level), 2)  AS avg_satisfaction,
       ROUND(AVG(avg_monthly_hours), 0)   AS avg_monthly_hours,
       ROUND(AVG(last_evaluation), 2)     AS avg_evaluation
FROM employees_clean
GROUP BY status;

-- 8. Turnover by tenure (years at the company)
SELECT tenure,
       COUNT(*)                         AS employees,
       ROUND(100.0 * AVG("left"), 1)    AS turnover_pct
FROM employees_clean
GROUP BY tenure
ORDER BY tenure;

-- 9. Promotions: were employees who left promoted less often?
SELECT CASE WHEN "left" = 1 THEN 'left' ELSE 'stayed' END AS status,
       ROUND(100.0 * AVG(promoted_last_5y), 1)  AS promoted_pct
FROM employees_clean
GROUP BY status;

-- 10. Rank departments and compare each with the company average
--     (subquery for the average, RANK() window function for the ranking)
SELECT RANK() OVER (ORDER BY AVG("left") DESC)                    AS rank,
       department,
       ROUND(100.0 * AVG("left"), 1)                              AS turnover_pct,
       ROUND(100.0 * (AVG("left") - (SELECT AVG("left") FROM employees_clean)), 1) AS diff_from_company_avg
FROM employees_clean
GROUP BY department
ORDER BY rank;
