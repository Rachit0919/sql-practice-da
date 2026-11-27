
CREATE DATABASE sales_db;
USE sales_db;


CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    product VARCHAR(50),
    quantity INT,
    price_per_unit DECIMAL(10,2),
    order_date DATE
);

INSERT INTO orders VALUES
(1, 'Aditi',   'Laptop',     2, 55000.00, '2024-07-01'),
(2, 'Ravi',    'Mobile',     1, 20000.00, '2024-07-02'),
(3, 'Seema',   'Tablet',     3, 15000.00, '2024-07-03'),
(4, 'Karan',   'Laptop',     1, 55000.00, '2024-07-04'),
(5, 'Neha',    'Mobile',     4, 20000.00, '2024-07-05'),
(6, 'Arjun',   'Tablet',     2, 15000.00, '2024-07-06'),
(7, 'Komal',   'Mobile',     1, 20000.00, '2024-07-07'),
(8, 'Aditi',   'Laptop',     1, 55000.00, '2024-07-08'),
(9, 'Ravi',    'Tablet',     2, 15000.00, '2024-07-09'),
(10, 'Seema',  'Mobile',     1, 20000.00, '2024-07-10');




select count(*) from orders
AS total_Orders;

select sum(quantity) from orders
as Total_quantity_sold;

select avg(price_per_unit) from orders
AS Avg_Price_per_Unit;

select order_id, product, price_per_unit from orders
order by price_per_unit desc
limit 1;


select sum(price_per_unit) as total_revenue
from orders ;


select * from orders;

--  7. Total quantity sold per product:

select product, sum(quantity) from orders
group by product ;

-- 8. Number of orders per customer:

select customer_name, count(*) as order_count
 from orders
group by customer_name;


--  Highest quantity ordered per customer:

select customer_name , max(quantity) as HIghest_quantity_order
from orders
group by customer_name;


--  Total revenue per customer:

select customer_name, sum(quantity * price_per_unit) as revenue_per_customer
from orders
group by customer_name;



-- Which customer placed the largest single order in terms of revenue?
select customer_name, (quantity * price_per_unit) as revenue_per_customer
from orders
order by revenue_per_customer desc
limit 1;

-- Which product brought in the most total revenue?

select product, sum(quantity  * price_per_unit) As highest_revenue
from orders
group by product
order by highest_revenue desc
limit 1;



-- Find the earliest and latest order date.

select min(order_date) as earliest_order, max(order_date) as latest_order
from orders;
select * from orders;


