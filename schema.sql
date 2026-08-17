use hr_payroll;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    budget DECIMAL(12, 2)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INT,
    manager_id INT, -- Self-referencing foreign key for hierarchy
    hire_date DATE,
    job_title VARCHAR(50),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
    FOREIGN KEY (manager_id) REFERENCES employees(emp_id)
);

CREATE TABLE salaries (
    salary_id INT PRIMARY KEY,
    emp_id INT,
    salary_amount DECIMAL(10, 2),
    effective_date DATE,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

CREATE TABLE performance_reviews (
    review_id INT PRIMARY KEY,
    emp_id INT,
    review_date DATE,
    rating INT, -- Rating scale: 1 to 5
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);