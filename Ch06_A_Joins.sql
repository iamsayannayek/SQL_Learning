-- Chapter - 1: JOINs
-- Combining Tables by Columns we use JOINs. Here, Our Table will be Wider.
-- Combining Tables by Rows we use SET Operators. here, Our Table will be LLonger.

-- # JOINs

-- ## NO JOIN
-- Q. Retrieve all data from customers and orders in two different reults.
SELECT *
FROM customers;

SELECT *
FROM orders;

-- ## INNER JOIN: Returns Only the matching Rows from both tables
-- Q. Get all customers along with their orders, but only for customers who have placed an order.
SELECT 
	c.id,
	c.first_name,
	o.order_id,
	o.sales,
	o.order_date
FROM customers AS c
INNER JOIN orders AS o 
ON c.id = o.customer_id;

-- ## LEFT JOIN: Returns All Rows from Left and Only Matching from Right
-- Q. Get all customers along with their orders, Including those without orders.
SELECT 
	c.id,
	c.first_name,
	o.order_id,
	o.sales,
	o.order_date
FROM customers AS c
LEFT JOIN orders AS o 
ON c.id = o.customer_id;

-- ## RIGHT JOIN: Returns All Rows from Right and Only Matching from Left
-- Q. Get all customers along with their orders, Including those without matching customers.
SELECT 
	c.id,
	c.first_name,
	o.order_id,
	o.sales,
	o.order_date
FROM customers AS c
RIGHT JOIN orders AS o 
ON c.id = o.customer_id;

-- ## FULL JOIN: Returns All Rows from Both Tables
-- Q. Get all customers and all orders, een if there's no match.
SELECT 
	c.id,
	c.first_name,
	o.order_id,
	o.sales,
	o.order_date
FROM customers AS c
FULL JOIN orders AS o 
ON c.id = o.customer_id;
