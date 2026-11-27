CREATE DATABASE employees;
USE employees;

CREATE TABLE staff (
    id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    age INT,
    department VARCHAR(50),
    salary INT
);

INSERT INTO staff (id, first_name, last_name, age, department, salary) VALUES
(1, 'Aditi',   'Verma',   25, 'HR',        30000),
(2, 'Ramesh',  'Kumar',   28, 'IT',        50000),
(3, 'Karan',   'Singh',   31, 'Finance',   55000),
(4, 'Seema',   'Rai',     22, 'HR',        28000),
(5, 'Anjali',  'Mehta',   35, 'IT',        62000),
(6, 'Deepak',  'Joshi',   27, 'Marketing', 40000),
(7, 'Komal',   'Yadav',   29, 'Finance',   48000),
(8, 'Arjun',   'Gill',    24, 'Tech',      45000),
(9, 'Ritu',    'Sharma',  26, 'HR',        30000),
(10,'Naman',   'Gupta',   30, 'Marketing', 39000);


-- LIKE
-- Get employees whose first name starts with 'A'.

select first_name from staff
where first_name like 'A%';

-- Get employees whose last name ends with 'a'.
select last_name from staff
where last_name like '%a';

-- Find employees whose first name contains 'ma' anywhere.
select first_name from staff
where first_name like '%ma%';

-- List employees whose last name is exactly 5 characters long.

select last_name from staff
where last_name like '_____';


-- BETWEEN Operator

-- Get employees aged between 25 and 30.

select first_name, age from staff
where age between 25 and 30;


-- IN Operator

-- Find employees who work in the HR or IT departments.

select first_name, department from staff
where department in ('hr', 'it');


-- Get employees whose age is 24, 26, or 30.

select first_name, age from staff
where age in ( 24, 26, 30);


-- Find employees whose first name is either 'Ramesh', 'Komal', or 'Anjali'.

select first_name from staff
where first_name in ('Ramesh', 'Komal',  'Anjali');

--  Bonus Challenge Questions

-- Get employees whose first name contains 'a' and are from 'Finance' or 'Marketing'.

select first_name, department from staff
where first_name like '%a%' and department in ('Finance' , 'Marketing');

-- Find employees who don’t work in IT or HR using NOT IN.

select first_name , department from staff
where department not in ('IT', 'HR');

select first_name , department from staff
where department not in ('IT', 'HR')
	or department is null;   -- when department can have null values
    

-- Get employees whose first name ends with 'l' or starts with 'D'.

select first_name from staff
where first_name in ('%l', 'D%');  -- it will not work because IN checks for exact values , % wildcards work only with LIKE, not with IN





select * from staff;