-- DML (Data Manipulation Language) Commands (INSERT/UPDATE/DELETE)

-- #-------- INSERT --------#
-- Q. Insert a new data into the customers table by Manual Way
INSERT INTO customers (id, first_name, country, score)
VALUES
	(6, 'Ananya', 'India', 950),
	(7, 'Sayan', 'India', 850),
	(8, 'Anna', 'UK', NULL);

-- Insert the data from the Source Table to the Target table not manually 
-- Q. Copy data from 'customers' table into 'persons'

INSERT INTO persons (id, person_name, birth_date, phone)
SELECT
	id,
	first_name,
	NULL,
	'Unknown'
FROM customers;


-- #-------- UPDATE --------#
-- Actually changes direct the data
-- Q. Change the score of customers with ID 6 to 0
UPDATE customers
SET
	score = 0
WHERE id = 6;

-- Change the score of customers with ID 10 to 0 and update the country to 'UK'
UPDATE customers
SET 
	country = 'UK',
	score = 0
WHERE id = 8;

-- Update all customers with a NULL score by setting their score to 0
UPDATE customers
	SET score = 0
WHERE score IS NULL; -- Don't used score = NULL, it's wrong


-- #-------- DELETE --------#
-- Delete the whole row
-- #NOTE: Always use WHERE to avoid Deleting all rows unintentionally
DELETE FROM customers
WHERE id = 6;

-- Q. Delete all data from the persons table
DELETE FROM persons; 
-- #Note: It's taking too large time for the deletion operation; that's we have TRUNCATE.

-- TRUNCATE
-- Clear the whole table at once without checking or logging.
TRUNCATE TABLE persons;
