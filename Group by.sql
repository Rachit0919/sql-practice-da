use company;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    job_title VARCHAR(30),
    salary INT,
    hire_date DATE
);

INSERT INTO employees (emp_id, emp_name, department, job_title, salary, hire_date) VALUES
(1, 'Riya',  'HR',    'Recruiter', 40000, '2020-05-10'),
(2, 'Aman',  'IT',    'Developer', 50000, '2021-06-12'),
(3, 'Karan', 'HR',    'Manager',   55000, '2019-03-18'),
(4, 'Neha',  'IT',    'Developer', 60000, '2022-01-25'),
(5, 'Priya', 'Sales', 'Executive', 35000, '2023-08-05'),
(6, 'Rahul', 'Sales', 'Manager',   48000, '2020-09-19'),
(7, 'Sneha', 'IT',    'Tester',    42000, '2023-02-10');



-- Basic Group By Tasks

-- 1. Show the total number of employees in each department.

select department , count(*) from employees
group by department;

-- 2. Display the average salary per department.

select department, avg(salary) as Avg_Salary from employees
group by department;

-- 3. Find the highest and lowest salary in each department.

select department, max(salary) as highest_salary, min(salary) as lowest_salary
from employees
group by department;



-- 4. Count how many employees work in each job title.
select job_title, count(*)
from employees
group by job_title;

-- 5. Show the total salary expense for each department.

select department, sum(salary) as expense
from employees
group by department;

-- Intermediate Tasks (Using HAVING / Multiple Columns)

-- 6. List departments having more than 2 employees.

select department, count(*) as Total_employees
from employees
group by department
having Total_employees > 2; 

-- 7. Find departments where the average salary exceeds ■45,000.

select department, avg(salary) as Average_Salary
from employees
group by department
having Average_Salary > 45000;

-- 8. Display the department and job title with the average salary for each combination.

select department, job_title, avg(salary) as Average_Salary
from employees
group by department, job_title; 

-- 9. Find how many employees were hired in each year (use YEAR(hire_date)).

select year(hire_date) as hire_date, count(*) as hired_employees
from employees
group by year(hire_date);

-- 10. Display the department with total salary greater than ■1,00,000.

select department, sum(salary) as total_salary
from employees
group by department
having total_salary > 100000;


-- Advanced Tasks
-- 11. Show the department having the maximum number of employees.

-- 12. Display the top 2 departments with the highest total salary (use ORDER BY and LIMIT).

select department, sum(salary) as total_salary
from employees
group by department
order by total_salary desc
limit 2;

-- 13. Find the average salary of employees joined after 2020, grouped by department.

select department, avg(salary)
from employees 
where year(hire_date) > 2020
group by department;

-- 14. For each department, show how many distinct job titles exist.

select  department, count(distinct job_title) as job_titles
from employees
group by department;

-- 15. List each department along with the average salary rounded to the nearest thousand.

select department, round(avg(salary), -3) as rouned_salary
from employees
group by department;


select * from employees;




