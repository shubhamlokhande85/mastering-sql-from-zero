-- 8. Clauses 
/*
SQL clauses are keywords used in SQL statements to specify conditions, filter data, 
sort results, group records, and perform operations on a database.
*/ 

# NOTE : SQL query writing order
-- 1. SELECT 
-- 2. FROM 
-- 3. JOIN 
-- 4. WHERE 
-- 5. GROUP BY 
-- 6. HAVING
-- 7. ORDER BY 
-- 8. LIMIT 

# NOTE : SQL query execution order
-- 1. FROM
-- 2. JOIN
-- 3. WHERE
-- 4. GROUP BY
-- 5. HAVING
-- 6. SELECT
-- 7. ORDER BY
-- 8. LIMIT




-- Clauses 

-- 1. SELECT 
-- 2. FROM 
-- 3. JOIN 
-- 4. WHERE 
-- 5. GROUP BY 
-- 6. HAVING
-- 7. ORDER BY 
-- 8. LIMIT 
-- 9. OFFSET 
-- 10. DISTINCT 




-- 1. SELECT
-- Used to retrieve data from a table.
-- syntax 
-- select * from table_name ; 

-- Eg 
use sqlmastery ;
show tables ;

select * from employee;

-- 2. FROM 
-- Specifies the which tables data we retrived 
-- Syntax 
-- primary_clause(select,delete ) * from table_name ; 

select * from student ; 

-- 3. Joins 

-- Combine reconrds from two or more table based on a related column 
-- Types of Joins 

-- left join 
-- Right Join 
-- Inner Join 
-- Outer Join 
-- Cross Join 
-- Self Join 

-- Syntax 
/* 
Select * From Table_Name1 Join_Name Table_Name2
ON Table_Name1.Common_Column_Name = Table_Name2.Common_Column_Name ; 
 */ 
 
# NOTE : In next Chaptor Joins covered in details  -- SQL 09. Joins 

-- Eg 
select * from student join smarks 
on student.sid = smarks.sid ;
 

-- 4. Where 
-- In SQL Where clause is used to filter records from table  based on conditons 
-- Eg 

select * from employee where Empid = 1 ; 

-- 5. Group By 

-- The GROUP BY clause in SQL is used to group rows that have the same values in one or more columns into summary rows.
/* 
It is commonly used with aggregate functions such as:
COUNT() – Counts the number of records.
SUM() – Calculates the total.
AVG() – Calculates the average.
MAX() – Finds the maximum value.
MIN() – Finds the minimum value.

-- Syntax 
SELECT column_name, aggregate_function(column_name)
FROM table_name
GROUP BY column_name;
*/
# Eg 


select scity,count(sid) as Total_Student 
from student 
GROUP BY scity ;

# NOTE : AS - ALIAS 
-- An Alias in SQL is a temporary name given to a table or column to make the query easier to read and understand
-- syntax 
-- SELECT column_name AS alias_name FROM table_name;

-- 6. Having 
-- In SQL having clause always used after group by clause
-- it is used to filter grouped records based on conditons 
-- syntax 
/* 
SELECT column_name, aggregate_function(column_name)
FROM table_name
GROUP BY column_name
HAVING Condition ; 
*/ 

# Eg 
select scity,count(sid) as Total_Student 
from student 
group by scity 
having count(sid) > 5 ;

-- 7. Order By 
-- In SQL Order By Clause is used to sorts records ascending or descending order 
-- syntax 
/* 
SELECT column_name, aggregate_function(column_name)
FROM table_name
GROUP BY column_name
HAVING Condition 
ORDER BY  Column_Name/ Alias_Name  ASC/DESC ; 
*/ 

select scity,count(sid) as Total_Student 
from student 
group by scity 
having count(sid) > 5 
ORDER BY Total_Student DESC; 

-- 8. Limit
-- In SQL Limit Clause is used to Restricts the number of records returned 
-- Syntax 
/*
SELECT column_name
FROM table_name
LIMIT number;
*/
-- Eg
select * from student
LIMIT 5 ; 

-- 9. Offset 
-- The OFFSET clause in SQL is used to skip a specified number of rows from the beginning of the result set.
-- It is commonly used with LIMIT for pagination
-- syntax 
/* 
SELECT column_name
FROM table_name
LIMIT number_of_rows OFFSET number_of_rows_to_skip;
*/ 
-- Eg 
select * from student
LIMIT 5 OFFSET 3 ; --  OFFSET 3 – Skips the first 3 records and LIMIT 5 – Returns the next 5 records.

-- 10. Distinct 
-- The DISTINCT keyword in SQL is used to retrieve only unique (different) values from a table.
--  It removes duplicate records from the query result
-- Syntax 
/*
SELECT DISTINCT column_name
FROM table_name;
*/ 
-- Eg 
select distinct sname
from student; 





 
