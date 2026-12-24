--  SQL 10.1 - Operators (part - 01 ) 

-- SQL operators are special symbols or keywords used to perform operations on data in a database
-- Used For 
/* 
-- Perform mathematical calculations.
-- Compare two values.
-- Check multiple conditions.
-- Search for specific values.
-- Combine conditions.
-- Check whether a value exists in a list or range
*/ 
-- Types of Operators 
-- 1. Arithmetic Operators                             -- Used to perform mathematical calculations.
-- 2. Comparison (Relational) Operators                -- Used to compare two values.
-- 3. Logical Operators                                -- Used to combine multiple conditions.
-- 4. Special Operators                                -- Used for specific conditions such as range, pattern and list checking.
-- 5. Bitwise Operators                                -- Used to perform operations on binary bits (supported by certain SQL databases).
-- 6. Set Operators                                    -- Used to combine the results of multiple SELECT queries.
-- 7. String Concatenation Operator                    -- Used to join two or more strings.


-- 1. Arithmetic Operators 
-- Arithmetic operators are used to perform mathematical calculations on numeric values in SQL.
/* 

Types of Arithmetic Operators
Operator             Name               Meaning
+                    Addition           Adds two values
-                    Subtraction        Subtracts one value from another
*                    Multiplication     Multiplies two values
/                    Division           Divides one value by another
%                    Modulus            Returns the remainder

*/ 
-- syntax 
-- SELECT value1  operator_ sign(+)  value2;

-- Eg 
select 10 + 10 As Total ; 
select 10 - 10 As Result ; 

-- 2. Comparison Operator 
-- Comparison operators are used to compare two values and return a TRUE, FALSE or sometimes UNKNOWN result.
/* 
Types of Comparison Operators
Operator                   Name                          Meaning

=                          Equal to                      Checks whether two values are equal
<>                         Not equal to                  Checks whether two values are different
!=                         Not equal to                  Another form of not equal
>                          Greater than                  Checks whether left value is greater
<                          Less than                     Checks whether left value is smaller
>=                         Greater than or equal to      Greater than or equal
<=                         Less than or equal to         Less than or equal

*/ 

-- Syntax 
/* 
SELECT * FROM table_name
WHERE column_name operator_ sign(=)  value;

*/ 

-- Eg . 1 
use sqlmastery; 

select *
from student 
where sid = 5 ; 

-- Eg . 2 

select * 
from student 
where sid != 1 ; 



-- 3. Logical Operators 
-- Logical operators are used in SQL to combine two or more conditions in a WHERE clause.
-- They return TRUE or FALSE based on the given conditions
-- Types of Logical Operator - AND , OR , NOT 
-- AND , OR GATE TRUTH TABLE 
/* 

A                 B          A AND B          A OR B
TRUE              TRUE       TRUE             TRUE
TRUE              FALSE      FALSE            TRUE
FALSE             TRUE       FALSE            TRUE
FALSE             FALSE      FALSE            FALSE

*/ 
-- NOT GATE TRUTH TABLE 
/* 

A                NOT A
TRUE             FALSE
FALSE            TRUE

*/ 


-- A. AND 

-- The AND operator returns TRUE only when all the specified conditions are TRUE.
-- Syntax 
/*
SELECT * FROM table_name
WHERE condition1 AND condition2;
*/ 

-- Eg 
use sqlmastery;
show tables; 

create table esalary 
(Eid int primary key , 
Ename  varchar(45) , 
Edepart_id int,
Esalary bigint ) ; 

insert into esalary 
(Eid , Ename, Edepart_id , Esalary) 
values 
(1,'Tomas', 1021 , 50000 ), 
(2,'Sam' , 1022 , 78000), 
(3,'Alex ' , 1023 , 90000 ); 

select * 
from esalary 
where  Esalary > 50000 AND Esalary < 100000 ; 


-- B.OR 

-- The OR operator returns TRUE when at least one of the specified conditions is TRUE
-- Syntax 
/*
SELECT * FROM table_name
WHERE condition1 OR condition2;
*/ 
select * 
from esalary 
where  Esalary > 50000 OR Esalary < 100000 ; 

-- C. NOT 
-- The NOT operator reverses the result of a condition. 
-- It returns TRUE when the specified condition is FALSE.

-- Syntax 
/* 
SELECT * FROM table_name
WHERE NOT condition;
*/ 

-- Eg 
Select *
from esalary 
where NOT Eid = 2 ; 

