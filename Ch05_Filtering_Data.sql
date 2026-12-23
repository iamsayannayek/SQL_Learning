-- WHERE operators
/*
## Comparison Operators
   =, <> =!, >, >=, <, <=
## Logical Operators
   AND, OR, NOT
## Range Operator
   BETWEEN
## Membership Operator
   IN, NOT IN
## Search Operator
   LIKE
*/

-- # Comparison Operators

-- '=' -> Checks if two values are equal
-- Retrieve all customers from Germany
SELECT *
FROM customers
WHERE country = 'Germany';

-- '<> !=' -> Checks if two values are not equal
-- Retrieve all customers who are not from Germany
SELECT *
FROM customers
WHERE country != 'Germany';

-- '>' -> Checks if a value is greater than another one



-- # Logical Operators

-- ## AND: Both the condition must be True
SELECT *
FROM customers
WHERE country = 'USA' AND score > 500;

-- ## OR: Either one condition needs to be True
SELECT *
FROM customers
WHERE country = 'USA' OR score > 500;

-- ## NOT: (Reverse) Excludes matching Values
-- Q. Retrieve all customers with a score NOT less than 500
SELECT *
FROM customers
WHERE NOT score < 500;


-- # Range Operator
-- ## BETWEEN: Check if a value is within a range
-- Q. Retrieve all customers whose score falls in a range between 100 and 500
SELECT *
FROM customers
WHERE SCORE BETWEEN 100 AND 500;

-- BY USING LOGICAL & COMPARISON OPERATORS
SELECT * 
FROM customers
WHERE score >= 100 AND score <= 500;


-- # Membership Operator
-- ## IN: Check if a value exists in a list
-- Q. Reterieve all customers from either Germany OR USA
SELECT *
FROM customers
WHERE country IN ('Germany', 'USA');

-- BY USING LOGICAL & COMPARISON OPERATORS
SELECT * 
FROM customers
WHERE country = 'Germany' OR country = 'USA';

-- #NOTE: Use 'IN' & 'NOT IN' instead of 'OR' for multiple values in the same column to simplify SQL

-- ## IN: Check if a value exists in a list
-- Q. Reterieve all customers which are not from either Germany OR USA
SELECT *
FROM customers
WHERE country NOT IN ('Germany', 'USA');

/*
# Serach Operator
LIKE: Search for a pattern in text
'%' -> Anything means multiple numbers of characters
'_' -> Exactly 1 character  
*/
-- Q. Find all customers whose first name starts with 'M'.
SELECT *
FROM customers
WHERE first_name LIKE 'M%';

-- Q. Find all customers whose first name ends with 'n'.
SELECT *
FROM customers
WHERE first_name LIKE '%n';

-- Q. Find all customers whose first name contains 'r'.
SELECT *
FROM customers
WHERE first_name LIKE '%r%';

-- Q. Find all customers whose first name has 'r' in the third position.
SELECT *
FROM customers
WHERE first_name LIKE '__r%';

-- Q. Find all customers names whose first name starts with the Vowels.
SELECT *
FROM customers
WHERE first_name LIKE '[AEIOU]%';


SELECT CAST(
    CEILING(
        AVG(
         CAST(Salary AS FLOAT)) - AVG(CAST(REPLACE(Salary, '0', '') AS FLOAT))
    ) AS INT
)
FROM EMPLOYEES;
