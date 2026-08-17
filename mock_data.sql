use hr_payroll;

-- Insert Departments
INSERT INTO departments (dept_id, dept_name, budget) VALUES
(10, 'Engineering', 750000.00),
(20, 'Data Science', 600000.00),
(30, 'Human Resources', 200000.00),
(40, 'Marketing', 350000.00);

-- Insert Employees (Hierarchy: Sophea -> Dara -> Others)
INSERT INTO employees (emp_id, first_name, last_name, dept_id, manager_id, hire_date, job_title) VALUES
(1, 'Sophea', 'Chan', 10, NULL, '2020-01-15', 'Engineering Director'),
(2, 'Dara', 'Rath', 10, 1, '2021-03-10', 'Senior Software Engineer'),
(3, 'Vireak', 'Seng', 10, 2, '2022-06-01', 'Flutter Developer'),
(4, 'Bora', 'Kim', 20, 1, '2021-11-15', 'Lead Data Scientist'),
(5, 'Srey', 'Neth', 20, 4, '2023-02-01', 'ML Engineer'),
(6, 'Kosal', 'Mony', 30, NULL, '2019-05-20', 'HR Manager'),
(7, 'Chhay', 'Lim', 40, NULL, '2022-08-10', 'Marketing Specialist');

-- Insert Salaries
INSERT INTO salaries (salary_id, emp_id, salary_amount, effective_date) VALUES
(101, 1, 95000.00, '2020-01-15'),
(102, 1, 110000.00, '2022-01-15'),
(103, 2, 70000.00, '2021-03-10'),
(104, 2, 82000.00, '2023-03-10'),
(105, 3, 50000.00, '2022-06-01'),
(106, 3, 58000.00, '2024-01-10'),
(107, 4, 88000.00, '2021-11-15'),
(108, 5, 62000.00, '2023-02-01'),
(109, 6, 65000.00, '2019-05-20'),
(110, 7, 48000.00, '2022-08-10');

-- Insert Performance Reviews
INSERT INTO performance_reviews (review_id, emp_id, review_date, rating) VALUES
(1, 1, '2023-12-15', 5),
(2, 2, '2022-12-15', 4),
(3, 2, '2023-12-15', 5),
(4, 3, '2023-12-15', 4),
(5, 4, '2022-12-15', 3),
(6, 4, '2023-12-15', 5),
(7, 5, '2023-12-15', 4),
(8, 6, '2023-12-15', 3);