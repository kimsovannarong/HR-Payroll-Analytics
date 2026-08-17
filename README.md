# SQL Challenge 03: HR & Payroll Analytics

## 📌 Overview
This project explores enterprise workforce analytics, compensation management, departmental budgets, organizational structure, and employee performance tracking.

## 🗄️ Database Schema
- **`departments`**: Organizational units and overall annual budget allocations.
- **`employees`**: Employee personal details, department mapping, job titles, and self-referencing manager IDs.
- **`salaries`**: Compensation history tracking salary amounts and effective start dates.
- **`performance_reviews`**: Performance ratings (scale 1 to 5) and evaluation dates.

---

## 🎯 Challenges (20 Questions)
1. **Employee Roster**: Retrieve a list of all employees along with their job titles and department names.
2. **Department Headcount**: Count the total number of employees in each department.
3. **Salary Summary**: Find the minimum, maximum, and average current salary across the entire company.
4. **Recent Hires**: List employees hired after January 1, 2022.
5. **Top Performers**: Find all employees who received a rating of 5 in their latest performance review.
6. **Budget Filter**: Select departments with an allocated budget exceeding $300,000.
7. **Above-Average Compensation**: Find employees whose current salary is higher than their department's average salary.
8. **Org Hierarchy (Self Join)**: Display each employee alongside their direct manager's full name.
9. **Budget Utilization**: Calculate total departmental spend on salaries vs. overall department budget.
10. **Promotion History**: List employees who have received more than one salary increase.
11. **Top Executives**: Identify employees who do not have an assigned manager.
12. **Highest Earner**: Find the highest-paid employee in each department.
13. **Average Tenure**: Calculate the average tenure (in years) of employees per department.
14. **Performance Trajectory**: Retrieve employees whose performance ratings improved year-over-year.
15. **Salary Gap Analysis**: Calculate the salary gap between each employee and the highest earner in their department.
16. **Departmental Median**: Find the median current salary for each department using `ROW_NUMBER()`.
17. **Recursive Org Tree**: Build a recursive CTE to display organizational management levels.
18. **Salary Compression**: Identify potential compression issues (subordinates earning within 15% or more of their direct manager's salary).
19. **Career Growth Rate**: Calculate overall salary growth percentage per employee across their history.
20. **Performance Rank**: Rank employees within each department based on performance ratings and salary amount.
