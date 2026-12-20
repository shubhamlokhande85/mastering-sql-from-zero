-- 7 . Constraints 
/* 
SQL Constraints are rules applied to table columns to maintain the accuracy, validity, 
and integrity of data in a database
*/ 

-- Constraints 
-- 1. NOT NULL
-- 2. UNIQUE 
-- 3. PRIMARY KEY
-- 4. FOREIGN KEY
-- 5. CHECK 
-- 6. DEFAULT


-- 1. NOT NULL 
-- Ensures that a column cannot contain NULL values
-- A value must be provided when inserting a record

-- 2. UNIQUE 
-- Ensures that all values in a column are different.
-- Duplicate values are not allowed.

-- 3. PRIMARY KEY 
-- Uniquely identifies each record in a table.
-- Cannot contain NULL values.
-- Does not allow duplicate values.
-- A table can have only one primary key constraint (which can contain multiple columns).

-- 4. FOREIGN KEY 
-- Establishes a relationship between two tables.
-- References the primary key or a unique key in another table.
-- Maintains referential integrity.

-- 5. CHECK 
-- Ensures that values satisfy a specified condition.
-- Invalid values are rejected.

-- 6. DEFAULT 
-- Assigns a default value when no value is provided during insertion.


-- EXAMPLE 

USE sqlmastery ;

CREATE TABLE student(
    sid INT PRIMARY KEY,
    department_id INT NOT NULL UNIQUE,
    sname VARCHAR(45) UNIQUE,
    scity VARCHAR(45) NOT NULL,
    seligiblity INT CHECK (seligiblity >= 18),
    sstatus VARCHAR(45) DEFAULT 'NA'
);

show tables;

CREATE TABLE smarks (
    sid INT PRIMARY KEY,
    sname VARCHAR(45) UNIQUE,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES student(department_id)
);

show tables ; 
