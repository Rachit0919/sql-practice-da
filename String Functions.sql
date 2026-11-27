CREATE DATABASE string_practice_db;
USE string_practice_db;
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(100),
    department VARCHAR(50),
    joining_date DATE
);

INSERT INTO employees (emp_id, full_name, email, department, joining_date) VALUES
(1, 'Aditi Sharma', 'aditi.sharma@company.com', 'HR', '2022-03-01'),
(2, 'Ravi Verma', 'ravi.v@company.com', 'Finance', '2023-01-15'),
(3, 'Seema Gupta', 'seema.g123@gmail.com', 'Marketing', '2021-11-30'),
(4, 'Karan Singh', 'karan_singh@outlook.com', 'IT', '2022-07-20'),
(5, 'Neha Reddy', 'nehareddy@company.com', 'Finance', '2023-05-05'),
(6, 'Jagga Coder', 'jagga.dev@yahoo.com', 'Engineering', '2024-01-10');

-- Show the length of each employee’s name.

select full_name,length(full_name) as Characters_in_Name
from employees;


-- Display all names in uppercase.

select full_name, ucase(full_name) as Name_in_Capital
from employees;

-- Extract the first name from full_name.

select full_name, substring_index(full_name, ' ', 1) as First_name
from employees;

-- Extract the domain name (e.g., gmail.com) from the email address.

select full_name, email, substring_index(email, '@', -1) as Domain_name
from employees;


-- Replace all emails ending with @company.com to @official.com.

select email , concat(substring_index(email, '@', 1), '@official.com') as changed_email
from employees
where email like '%@company.com';


-- Concatenate full name and department in a single column.

select full_name, email, concat(full_name,'  ',  email) as details
from employees;


-- Trim any leading or trailing spaces from the full name. (leading means space before the first word and trailing means space after the last words)

select full_name, trim(full_name) as changed_names
from employees;


-- Show the first 4 characters of the email.


select email, left(email, 4) from employees;

-- Show the last 3 characters of the department name.

select department, right(department, 3) from employees;

-- Get the position of @ in the email field.

select email, locate('@', email) from employees;   -- position (1-based index), returns 0 if not found

-- Find employees who joined in 2023 and display their name in lowercase.

select lcase(full_name) from employees
where year(joining_date) = 2023;  


-- 2️⃣ How to check for a particular month
SELECT *
FROM employees
WHERE YEAR(joining_date) = 2023
  AND MONTH(joining_date) = 5;  -- and same for week too
  
  
-- Count how many employees use the @company.com domain.
select  count(*) as 'Number of employees use @company.com'from employees
where email like '%@company.com';


-- Extract last name from full_name.

select full_name, substring_index(full_name, ' ', -1) as last_name
from employees;

-- Show only the employee records where the department name starts with 'F'.

select * from employees
where department like 'F%';

select * from employees;