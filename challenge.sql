use hr_payroll;

-- Q1
SELECT e.emp_id, e.first_name, e.last_name, e.job_title, d.dept_name
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id;

-- Q2
SELECT d.dept_name, COUNT(e.emp_id) AS employee_count
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name;

-- Q3
WITH LatestSalaries AS (
    SELECT 
        emp_id, 
        salary_amount,
        ROW_NUMBER() OVER (PARTITION BY emp_id ORDER BY effective_date DESC) AS rnk
    FROM salaries
)
SELECT 
    MIN(salary_amount) AS min_salary,
    MAX(salary_amount) AS max_salary,
    ROUND(AVG(salary_amount), 2) AS avg_salary
FROM LatestSalaries
WHERE rnk = 1;

-- Q4
SELECT emp_id, first_name, last_name, hire_date, job_title
FROM employees
WHERE hire_date > '2022-01-01';

-- Q5
WITH LatestReviews AS (
    SELECT 
        emp_id, 
        rating,
        ROW_NUMBER() OVER (PARTITION BY emp_id ORDER BY review_date DESC) AS rnk
    FROM performance_reviews
)
SELECT 
    e.emp_id, 
    e.first_name, 
    e.last_name, 
    lr.rating
FROM employees e
JOIN LatestReviews lr ON e.emp_id = lr.emp_id
WHERE lr.rnk = 1 AND lr.rating = 5;

-- Q6
SELECT dept_id, dept_name, budget
FROM departments
WHERE budget > 300000.00;

-- Q7
WITH CurrentSalaries AS (
    SELECT 
        emp_id, 
        salary_amount,
        ROW_NUMBER() OVER (PARTITION BY emp_id ORDER BY effective_date DESC) AS rnk
    FROM salaries
),
DeptAvgSalaries AS (
    SELECT 
        e.dept_id, 
        AVG(cs.salary_amount) AS avg_dept_salary
    FROM employees e
    JOIN CurrentSalaries cs ON e.emp_id = cs.emp_id AND cs.rnk = 1
    GROUP BY e.dept_id
)
SELECT 
    e.emp_id, 
    e.first_name, 
    e.last_name, 
    cs.salary_amount, 
    ROUND(das.avg_dept_salary, 2) AS dept_avg
FROM employees e
JOIN CurrentSalaries cs ON e.emp_id = cs.emp_id AND cs.rnk = 1
JOIN DeptAvgSalaries das ON e.dept_id = das.dept_id
WHERE cs.salary_amount > das.avg_dept_salary;

-- Q8
SELECT 
    e.emp_id,
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    e.job_title,
    COALESCE(CONCAT(m.first_name, ' ', m.last_name), 'Top Executive / None') AS manager_name
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.emp_id;

-- Q9
WITH CurrentSalaries AS (
    SELECT 
        emp_id, 
        salary_amount,
        ROW_NUMBER() OVER (PARTITION BY emp_id ORDER BY effective_date DESC) AS rnk
    FROM salaries
)
SELECT 
    d.dept_name,
    d.budget,
    COALESCE(SUM(cs.salary_amount), 0) AS total_salary_spend,
    ROUND((COALESCE(SUM(cs.salary_amount), 0) / d.budget) * 100, 2) AS budget_utilized_pct
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
LEFT JOIN CurrentSalaries cs ON e.emp_id = cs.emp_id AND cs.rnk = 1
GROUP BY d.dept_id, d.dept_name, d.budget;

-- Q10
SELECT e.emp_id, e.first_name, e.last_name, COUNT(s.salary_id) AS salary_records
FROM employees e
JOIN salaries s ON e.emp_id = s.emp_id
GROUP BY e.emp_id, e.first_name, e.last_name
HAVING COUNT(s.salary_id) > 1;

-- Q11
SELECT emp_id, first_name, last_name, job_title
FROM employees
WHERE manager_id IS NULL;

-- Q12
WITH CurrentSalaries AS (
    SELECT 
        emp_id, 
        salary_amount,
        ROW_NUMBER() OVER (PARTITION BY emp_id ORDER BY effective_date DESC) AS rnk
    FROM salaries
),
RankedDeptSalaries AS (
    SELECT 
        e.emp_id, 
        e.first_name, 
        e.last_name, 
        e.dept_id, 
        cs.salary_amount,
        DENSE_RANK() OVER (PARTITION BY e.dept_id ORDER BY cs.salary_amount DESC) AS dept_rank
    FROM employees e
    JOIN CurrentSalaries cs ON e.emp_id = cs.emp_id AND cs.rnk = 1
)
SELECT 
    d.dept_name, 
    rds.first_name, 
    rds.last_name, 
    rds.salary_amount
FROM RankedDeptSalaries rds
JOIN departments d ON rds.dept_id = d.dept_id
WHERE rds.dept_rank = 1;

-- Q13
SELECT 
    d.dept_name,
    ROUND(AVG(DATEDIFF(CURRENT_DATE, e.hire_date) / 365.25), 2) AS avg_tenure_years
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_id, d.dept_name;

-- Q14
WITH RatedReviews AS (
    SELECT emp_id, rating, review_date,
           LAG(rating) OVER (PARTITION BY emp_id ORDER BY review_date) AS prev_rating
    FROM performance_reviews
)
SELECT DISTINCT e.emp_id, e.first_name, e.last_name, rr.prev_rating, rr.rating AS current_rating
FROM RatedReviews rr
JOIN employees e ON rr.emp_id = e.emp_id
WHERE rr.prev_rating IS NOT NULL AND rr.rating > rr.prev_rating;

-- Q15
WITH CurrentSalaries AS (
    SELECT emp_id, salary_amount,
           ROW_NUMBER() OVER (PARTITION BY emp_id ORDER BY effective_date DESC) as rnk
    FROM salaries
),
DeptMaxSalaries AS (
    SELECT e.dept_id, MAX(cs.salary_amount) AS max_salary
    FROM employees e
    JOIN CurrentSalaries cs ON e.emp_id = cs.emp_id AND cs.rnk = 1
    GROUP BY e.dept_id
)
SELECT 
    e.first_name, e.last_name, d.dept_name, cs.salary_amount AS emp_salary,
    dms.max_salary AS max_dept_salary,
    (dms.max_salary - cs.salary_amount) AS gap_from_top_earner
FROM employees e
JOIN CurrentSalaries cs ON e.emp_id = cs.emp_id AND cs.rnk = 1
JOIN departments d ON e.dept_id = d.dept_id
JOIN DeptMaxSalaries dms ON e.dept_id = dms.dept_id;

-- Q16
WITH CurrentSalaries AS (
    SELECT e.emp_id, e.dept_id, s.salary_amount,
           ROW_NUMBER() OVER (PARTITION BY e.dept_id ORDER BY s.salary_amount) AS row_num,
           COUNT(*) OVER (PARTITION BY e.dept_id) AS total_count
    FROM employees e
    JOIN salaries s ON e.emp_id = s.emp_id
    WHERE s.effective_date = (SELECT MAX(effective_date) FROM salaries WHERE emp_id = e.emp_id)
)
SELECT d.dept_name, ROUND(AVG(salary_amount), 2) AS median_salary
FROM CurrentSalaries cs
JOIN departments d ON cs.dept_id = d.dept_id
WHERE row_num IN (FLOOR((total_count + 1) / 2), FLOOR((total_count + 2) / 2))
GROUP BY d.dept_id, d.dept_name;

-- Q17
WITH RECURSIVE OrgHierarchy AS (
    -- Anchor member: Top-level managers (no manager_id)
    SELECT emp_id, first_name, last_name, manager_id, 1 AS hierarchy_level
    FROM employees
    WHERE manager_id IS NULL
    
    UNION ALL
    
    -- Recursive member: Employees reporting to managers
    SELECT e.emp_id, e.first_name, e.last_name, e.manager_id, oh.hierarchy_level + 1
    FROM employees e
    JOIN OrgHierarchy oh ON e.manager_id = oh.emp_id
)
SELECT emp_id, first_name, last_name, manager_id, hierarchy_level
FROM OrgHierarchy
ORDER BY hierarchy_level, emp_id;

-- Q18
WITH CurrentSalaries AS (
    SELECT emp_id, salary_amount,
           ROW_NUMBER() OVER (PARTITION BY emp_id ORDER BY effective_date DESC) as rnk
    FROM salaries
)
SELECT 
    e.emp_id AS sub_id, CONCAT(e.first_name, ' ', e.last_name) AS subordinate_name, sub_s.salary_amount AS sub_salary,
    m.emp_id AS mgr_id, CONCAT(m.first_name, ' ', m.last_name) AS manager_name, mgr_s.salary_amount AS manager_salary
FROM employees e
JOIN CurrentSalaries sub_s ON e.emp_id = sub_s.emp_id AND sub_s.rnk = 1
JOIN employees m ON e.manager_id = m.emp_id
JOIN CurrentSalaries mgr_s ON m.emp_id = mgr_s.emp_id AND mgr_s.rnk = 1
WHERE sub_s.salary_amount >= (mgr_s.salary_amount * 0.85);

-- Q19
WITH FirstLastSalaries AS (
    SELECT 
        emp_id,
        FIRST_VALUE(salary_amount) OVER (PARTITION BY emp_id ORDER BY effective_date ASC) AS starting_salary,
        FIRST_VALUE(salary_amount) OVER (PARTITION BY emp_id ORDER BY effective_date DESC) AS current_salary,
        COUNT(salary_id) OVER (PARTITION BY emp_id) AS salary_record_count
    FROM salaries
)
SELECT DISTINCT 
    e.emp_id, e.first_name, e.last_name, fls.starting_salary, fls.current_salary,
    ROUND(((fls.current_salary - fls.starting_salary) / fls.starting_salary) * 100, 2) AS overall_growth_pct
FROM employees e
JOIN FirstLastSalaries fls ON e.emp_id = fls.emp_id
WHERE fls.salary_record_count > 1;

-- Q20
WITH LatestSalaries AS (
    SELECT emp_id, salary_amount,
           ROW_NUMBER() OVER (PARTITION BY emp_id ORDER BY effective_date DESC) as rnk
    FROM salaries
),
LatestReviews AS (
    SELECT emp_id, rating,
           ROW_NUMBER() OVER (PARTITION BY emp_id ORDER BY review_date DESC) as rnk
    FROM performance_reviews
)
SELECT 
    e.emp_id, e.first_name, e.last_name, d.dept_name,
    COALESCE(lr.rating, 0) AS latest_rating,
    ls.salary_amount,
    DENSE_RANK() OVER (
        PARTITION BY e.dept_id 
        ORDER BY COALESCE(lr.rating, 0) DESC, ls.salary_amount DESC
    ) AS performance_rank_in_dept
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
LEFT JOIN LatestSalaries ls ON e.emp_id = ls.emp_id AND ls.rnk = 1
LEFT JOIN LatestReviews lr ON e.emp_id = lr.emp_id AND lr.rnk = 1;




