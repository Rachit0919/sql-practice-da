show databases;
use company;
CREATE TABLE department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);


INSERT INTO department VALUES
(10, 'HR', 'Delhi'),
(20, 'IT', 'Bangalore'),
(30, 'Finance', 'Mumbai'),
(40, 'Marketing', 'Pune'),
(50, 'Operations', 'Chennai');


CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT,
    salary INT,
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);

INSERT INTO employee VALUES
(1, 'Rohan', 10, 40000),
(2, 'Amit', 20, 60000),
(3, 'Neha', 20, 70000),
(4, 'Priya', 30, 55000),
(5, 'Karan', NULL, 45000),
(6, 'Sneha', 10, 50000),
(7, 'Rahul', NULL, 65000);

select * from employee;
select * from department;

-- Section A: Two Table JOINs
-- Table 1: employee
-- emp_id, emp_name, dept_id, salary
-- Table 2: department
-- dept_id, dept_name, location
-- 1. Display employee name and department name using INNER JOIN.

select e.emp_name, d.dept_name
from employee e
join department d on e.dept_id = d.dept_id;

-- 2. Display all employees even if they are not assigned to any department.

select e.emp_name, d.dept_name
from employee e
left join department d on e.dept_id = d.dept_id;

-- 3. Display all departments even if they have no employees.

select e.emp_name, d.dept_name
from employee e
right join department d on e.dept_id = d.dept_id;

-- 4. Find employees who are not assigned to any department.

select e.emp_name, d.dept_name    -- needs to be practice again
from employee e
 left join department d on  e.dept_id = d.dept_Id
 where d.dept_id is null;


-- 5. Count number of employees in each department.

select d.dept_name, count(e.emp_id) as 'No_of_emp_dept'   -- needs to be practiced again
from  department d
left join  employee e on e.dept_id = d.dept_id
group by d.dept_id;

-- 6. Display departments with zero employees. 

select d.dept_name, count(e.emp_id) as 'No_of_emp_dept'                          -- needs to be practiced again
from  department d
left join  employee e on e.dept_id = d.dept_id
group by d.dept_id
having count(e.emp_id) = 0;

-- 7. Use NATURAL JOIN to display employee and department details.

select emp_name, dept_name						-- when use natural join never use table alias
from employee e
natural join department d;

-- 8. Show average salary department-wise.

select d.dept_name, avg(e.salary) as 'Dept_wise_Avg_Salary'
from employee e
left join department d on e.dept_id = d.dept_id
group by d.dept_id;

-- Section B: Three Table JOINs
-- Table 1: student
-- student_id, student_name, course_id
-- Table 2: course
-- course_id, course_name, trainer_id
-- Table 3: trainer
-- trainer_id, trainer_name, experience_years

CREATE TABLE trainer (
    trainer_id INT PRIMARY KEY,
    trainer_name VARCHAR(50),
    experience_years INT
);
CREATE TABLE course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    trainer_id INT,
    FOREIGN KEY (trainer_id) REFERENCES trainer(trainer_id)
);
CREATE TABLE student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    course_id INT,
    FOREIGN KEY (course_id) REFERENCES course(course_id)
);
INSERT INTO trainer VALUES
(1, 'Arjun', 8),
(2, 'Meera', 5),
(3, 'Rahul', 10),
(4, 'Sonal', 3);


INSERT INTO course VALUES
(101, 'SQL', 1),
(102, 'Python', 2),
(103, 'Java', 3),
(104, 'Web Development', NULL);


INSERT INTO student VALUES
(1, 'Amit', 101),
(2, 'Neha', 101),
(3, 'Rohan', 102),
(4, 'Priya', 103),
(5, 'Karan', NULL),
(6, 'Sneha', 102);



select * from course;
select * from trainer;
select * from student;

-- 1. Display student name, course name, and trainer name.

select s.student_name, c.course_name, t.trainer_name
from student s
join course c on s.course_id = c. course_id
join trainer t on c.trainer_id = t.trainer_id;



-- 2. Display all students even if trainer is not assigned.

select s.student_id, s.student_name, c.course_name, t.trainer_name
from student s
left  join course c on s.course_id = c. course_id
left join trainer t on c.trainer_id = t.trainer_id;


-- 3. Count number of students per course.

select c.course_name, count(s.student_id) as 'student_per_course'
from student s
right  join course c on s.course_id = c. course_id
group by c.course_name;


   -- If the students are not enrolled in any course  -- need for practice again
select 
    coalesce(c.course_name, 'Others') as course_name,
    count(s.student_id) as student_per_course
from student s
left join course c
    on s.course_id = c.course_id
group by coalesce(c.course_name, 'Others');



-- 4. Display trainers who are not assigned to any course.
select * from course;
select * from trainer;
select * from student;

select t.trainer_name  , c.trainer_id   -- need to practice again
from trainer t
left join course c on c.trainer_id = t.trainer_id
where  (c.trainer_id) is null;

-- 5. Display courses along with total students enrolled.

select c.course_name, count(s.student_Id)
from course c
left join student s on c.course_id = s.course_id
group by c.course_id;

-- 6. Display student name and trainer experience.

select * from course;
select * from trainer;
select * from student;

select s.student_name,t.trainer_name, t.experience_years
from student s
left join course c on s.course_id = c.course_id
left join trainer t on c.trainer_id = t.trainer_id;


-- 7. Use LEFT JOIN and RIGHT JOIN combination to show complete data.



-- 8. Identify courses without students.

select * from course;
select * from trainer;
select * from student;

select c.course_name , count(student_id)
from course c
left join student s on  c.course_id = s.course_id
group by c.course_name
having count(student_id) = 0;



select c.course_name									-- need to be practiced again
from course c
left join student s
  on c.course_id = s.course_id
where s.student_id is null;




-- Bonus (Interview Level):
-- 1. Difference between INNER JOIN and NATURAL JOIN with example.

-- INNER JOIN

-- We explicitly specify how tables are joined.

-- select e.emp_name, d.dept_name
-- from employee e
-- inner join department d
--  on e.dept_id = d.dept_id;

-- Key points
--  Join condition is explicit
-- Safe and predictable
-- Preferred in real projects


-- NATURAL JOIN

-- The database automatically joins tables on columns with the same name and compatible type.

-- select emp_name, dept_name
-- from employee
-- natural join department;


-- What happens internally

-- employee.dept_id = department.dept_id

-- ⚠️ Why NATURAL JOIN is risky
-- If later both tables get another same-named column (e.g. location), NATURAL JOIN will silently join on both columns and break results.


-- 2. Why FULL JOIN is not supported in MySQL? How do you achieve it?
-- 3. JOIN vs Subquery – which is better and why?

-- Short answer

/* 👉 JOIN is usually better, but both have their place.
JOIN
select e.emp_name, d.dept_name
from employee e
join department d
  on e.dept_id = d.dept_id;


Pros

Faster (optimiser-friendly)

More readable for relationships

Preferred in production

Best for

Combining tables

Reporting

Analytics

Subquery

Pros

Clear for conditions

Good for ALL, ANY, EXISTS

Sometimes more intuitive

Best for

Filtering

“Relative” conditions

Business logic checks

*/