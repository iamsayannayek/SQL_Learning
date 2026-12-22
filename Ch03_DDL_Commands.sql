-- DDL (Data Definition Language) Commands

--  #-------- CREATE --------#
-- Create a new table called persons with columns: id, person_name, birth_date and phone
CREATE TABLE persons (
	id INT NOT NULL,
	person_name VARCHAR(50) NOT NULL,
	birth_date DATE,
	phone VARCHAR(15) NOT NULL,
	CONSTRAINT pk_persons PRIMARY KEY (id)
);

-- #-------- ALTER --------#
--		Edit your definition of the existing Table; like changing data type of a column
-- Q. Add a new column called email to the persons table
ALTER TABLE persons
ADD email VARCHAR(50) NOT NULL;

-- Remove the column phone from the persons table
ALTER TABLE persons
DROP COLUMN phone;


-- #-------- DROP --------#
-- Q. Delete the table persons from the MyDatabase
DROP TABLE persons;
