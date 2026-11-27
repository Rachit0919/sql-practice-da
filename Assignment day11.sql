CREATE DATABASE assignment;
USE assignment;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    department VARCHAR(50),
    salary DECIMAL(10, 2) CHECK (salary > 0),
    joining_date DATE NOT NULL,
    age INT CHECK (age >= 18)
);

INSERT INTO employees (first_name, last_name, department, salary, joining_date, age) VALUES
('Amit', 'Sharma', 'IT', 60000.00, '2022-05-01', 29),
('Neha', 'Patel', 'HR', 55000.00, '2021-08-15', 32),
('Ravi', 'Kumar', 'Finance', 70000.00, '2020-03-10', 35),
('Anjali', 'Verma', 'IT', 65000.00, '2019-11-22', 28),
('Suresh', 'Reddy', 'Operations', 50000.00, '2023-01-10', 26);

-- Q1: Retrieve all employees’ first_name and their departments.

select first_name, department from employees;


-- Q2: Update the salary of all employees in the 'IT' department by increasing it by 10%.
SET SQL_SAFE_UPDATES = 0;

update employees
set salary = salary + 0.1 * salary
where department= 'IT';

select salary from employees
where department = 'IT';


-- Q3: Delete all employees who are older than 34 years.

delete from employees
where age>34;

-- Q4: Add a new column `email` to the `employees` table.
alter table employees
add column email varchar(500) unique;

-- Q5: Rename the `department` column to `dept_name`.
alter table employees
rename column department to dept_name;



-- Q6: Retrieve the names of employees who joined after January 1, 2021.

select concat(first_name, ' ', last_name) as Full_name
from employees
where joining_date  > '2021-01-01' ;


-- Q7: Change the data type of the `salary` column to `INTEGER`.

alter table employees
modify column salary INT;


-- Q8: List all employees with their age and salary in descending order of salary.

select concat(first_name, ' ', last_name) as Full_name, age, salary
from employees
order by salary desc;


-- Q9: Insert a new employee with the following details: 
-- 		('Raj', 'Singh', 'Marketing', 60000, '2023-09-15', 30)




insert into employees(first_name, last_name, dept_name, salary, joining_date, age) Values('Raj', 'Singh', 'Marketing', 60000, '2023-09-15', 30);

-- insert into employees Values('Raj', 'Singh', 'Marketing', 60000, '2023-09-15', 30), it will not work as employee_id is missing


-- above query will works only if the values are in the exact same order as the table columns and values for every column is present . 


-- Update age of employee +1 to every employee
update  employees
set age = age + 1; 


select * from employees;