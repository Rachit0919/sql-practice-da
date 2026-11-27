CREATE DATABASE employees2;
USE employees2;
CREATE TABLE employees (
  emp_id INT PRIMARY KEY,
  emp_name VARCHAR(50),
  department_id INT
);

CREATE TABLE departments (
  department_id INT PRIMARY KEY,
  department_name VARCHAR(50)
);
INSERT INTO departments (department_id, department_name) VALUES
(1, 'HR'),
(2, 'Finance'),
(3, 'IT'),
(4, 'Marketing');
INSERT INTO employees (emp_id, emp_name, department_id) VALUES
(101, 'Aditi Sharma', 1),
(102, 'Ravi Verma', 2),
(103, 'Seema Gupta', 1),
(104, 'Karan Singh', 3),
(105, 'Neha Reddy', NULL), -- No department
(106, 'Arjun Roy', 5);     -- Non-existent department


-- PRACTICE QUESTIONS
-- 🔹 1. INNER JOIN
-- Show all employees along with their department names.