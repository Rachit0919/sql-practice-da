CREATE DATABASE customer;
use customer;
CREATE TABLE customers (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(100),
    city VARCHAR(50),
    age INT,
    orders INT
);
USE customer;

INSERT INTO customers (id, name, email, city, age, orders) VALUES
(1, 'Aditi',   'aditi@gmail.com',   'Delhi',     25, 5),
(2, 'Ramesh',  NULL,                'Mumbai',    32, 3),
(3, 'Seema',   'seema@gmail.com',  'Delhi',     29, NULL),
(4, 'Arjun',   'arjun@yahoo.com',  'Bangalore', 24, 7),
(5, 'Nisha',   NULL,                'Delhi',     31, 2),
(6, 'Ravi',    'ravi@gmail.com',   'Mumbai',    28, 5),
(7, 'Karan',   'karan@outlook.com','Delhi',     35, NULL),
(8, 'Komal',   NULL,                'Chennai',   25, 4),
(9, 'Neha',    'neha@gmail.com',   'Mumbai',    30, 5),
(10,'Naman',   'naman@yahoo.com',  'Delhi',     28, 1);

-- Null handling
-- Find all customers whose email is NULL.

select * from customers
where email = NULL;    -- In SQL, NULL cannot be compared using =., so this is wrong

select * from customers
where email is null;


-- -- Find customers who have placed any orders (i.e., orders is NOT NULL).
select * from customers
where orders is not null;

-- Show all customers whose orders are NULL and city is 'Delhi'.

select * from customers
where orders is null and city = 'Delhi';


-- 2. ORDER BY

-- List all customers ordered by age in ascending order.

select * from customers
order by age;


-- Show customers from Mumbai, ordered by name A–Z.

select * from customers
where city = 'Mumbai'
order by name;


--  3. DISTINCT
-- Find all unique cities where customers are from.

select distinct(city) from customers;


-- Get the distinct age values of customers.

select distinct(age) from customers;


-- How many different email providers are there?
-- (Hint: use SUBSTRING_INDEX(email, '@', -1) in MySQL)

select distinct(substring_index(email, '@', '-1')) as email_providers from customers;   -- this will show null also

select distinct(substring_index(email, '@', '-1')) as email_providers
from customers
where email is not null; -- this will not show null

-- 4. COUNT
-- Count the total number of customers.

select count(id) from customers;

-- Count how many customers have provided an email.

select count(*) from customers
where email is not null;


-- Count customers from each city.

select city ,count(*) from customers
group by city;


-- 5. LIMIT

-- Show the top 5 youngest customers.

select name, age from customers
order by age 
limit 5;


-- Show the top 3 customers with highest orders.

select name,orders from customers
order by orders desc
limit 3;



-- Show the 2nd and 3rd youngest customers using LIMIT with OFFSET.
select name, age from customers
order by age 
limit 2 offset 1;


-- 🔥 Bonus Combo Questions
-- Count how many customers are from Delhi and have NULL orders.

select name, city, orders from customers
where city = 'Delhi' and orders is null;

select count(*) from customers
where city = 'Delhi' and orders is null;



-- List customers with email ending in 'gmail.com', ordered by name.

select name, email from customers
where email like '%gmail.com'
order by name;

-- Show distinct cities that have at least one customer with orders > 4.

select distinct city from customers
where orders > 4;

-- Count distinct ages of customers who live in Mumbai.

select distinct age from customers
where city = 'Mumbai';

select distinct age, name from customers   -- this is wrong now distinct will work as distinct(age, names) not understood then gpt it.
where city = 'Mumbai';

-- Find the top 3 cities by number of customers.

select city, count(*) as population from customers
group by city
order by population desc
limit 3;

select * from customers;