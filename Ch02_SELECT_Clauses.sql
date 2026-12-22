USE MyDatabase

-- Retrieve All customer Data
SELECT * 
FROM customers;

-- Retrieve All Order Data
SELECT * 
FROM orders;

-- Retrieve each customer's name, country, and score.
SELECT
	first_name,
	country,
	score
FROM customers;

-- Retrieve customers with a score not equal to 0
SELECT
	first_name,
	score
FROM customers
WHERE score != 0;

-- Retrieve customers from Germany
SELECT 
	first_name,
	country
FROM customers
WHERE country = 'Germany';


-- Retrieve all customers and sort the resullts by the highest score first
SELECT * 
FROM customers
ORDER BY score DESC;

-- Retrieve all customers and sort the results by the country and then by the highest score
SELECT *
FROM customers
ORDER BY country ASC, score DESC;


-- Find the total score for each country and sorted by Highest Score
SELECT 
	country,
	SUM(score) AS total_score
FROM customers
GROUP BY country
ORDER BY total_score DESC;

-- Find the total score and total number of customers for each country
SELECT 
	country,
	SUM(score) AS total_score,
	COUNT(id) AS total_customers
FROM customers
GROUP BY country;

/*
Find the average score for each country considering only customers with a score not equal to 0
And return only those countries with an average score greater than 430
*/
SELECT
	country,
	AVG(score) AS AverageScore
FROM customers
WHERE score != 0
GROUP BY country
HAVING AVG(score) > 430;

-- Return unique list of all countries
SELECT DISTINCT
	country
FROM customers;

-- Note: Don't use DISTINCT unless it's necessary; it can slow down your query

-- Retrieve the top 3 customers with the highest scores
SELECT TOP 3 *
FROM customers
ORDER BY score DESC;

-- Retrieve the lowest 2 customers based on the score
SELECT TOP 2 *
FROM customers
ORDER BY score ASC;

-- Get the Two Most Recent Orders
SELECT TOP 2 * 
FROM orders
ORDER BY order_date DESC;

-- HIRARCHY OF Executes SELECT and Associated Caluses
SELECT
DISTINCT
TOP 3
country,
SUM(score) AS total_score
FROM customers
WHERE score != 0
GROUP BY country
HAVING SUM(score) > 480
ORDER BY country ASC;

/*
Execution Order
1. FROM
2. WHERE
3. GROUP BY
4. HAVING
5. SELECT 
6. DISTINCT
7. ORDER BY
8. TOP
*/


-- Static Value
SELECT 123 AS Static_Value;

SELECT
	id,
	first_name,
	'New Customer' AS CustomerType
FROM customers
----------------------------------------------------------------------------