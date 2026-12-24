-- SQL 09 . JOINS 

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
 
 
# Rules To Create Joins Between Tables 
/*
No.   Rule
1     Tables should have a related column.
2.    Common columns should have the same or compatible data types.
3.    Common columns should contain related values for matching.
4     Specify the joining condition using ON (for regular joins).
5     Primary Key  and Foreign Key relationships are recommended, not compulsory.
*/ 



# 1. Left Join
-- In sql left join return all records from left table and matching records from right table 
-- LEFT JOIN returns all records from the left table and matching records from the right table.
-- If there is no matching record in the right table, SQL returns NULL

-- syntax 
/*
select * 
from table1
LEFT JOIN table2 
ON
table1.common_col = table2.common.col ; 
*/ 

-- Eg
Use sqlmastery ;
show tables;

select * 
from student 
LEFT JOIN smarks 
ON 
student.sid = smarks.sid ;



# 2. Right join 
-- In Sql right join return all records from right table and matching records from left table 
-- if there is no matching records in left table then it returns null 
-- syntax 
/*
select * 
from table1
RIGHT JOIN table2 
ON
table1.common_col = table2.common.col ; 
*/ 

-- Eg 
select * 
from student 
RIGHT JOIN smarks 
ON 
student.sid = smarks.sid ;


# 3. Inner Join 
-- In Sql inner join 
-- INNER JOIN returns only those records that have matching values in both tables.
-- it displays only common records from both tables
-- Syntax 
/* 
SELECT *
FROM Table1
INNER JOIN Table2
ON Table1.Common_Column = Table2.Common_Column;
*/
-- Eg 
Use sqlmastery ;
show tables;

select * 
from student 
INNER JOIN smarks 
ON 
student.sid = smarks.sid ;




# 4. Full Outer Join 
-- FULL OUTER JOIN returns all records from both tables.
-- It includes matching records as well as non-matching records from both tables.
-- Where there is no matching record, SQL returns NULL.
# Note: MySQL does not directly support FULL OUTER JOIN. We can achieve similar results using LEFT JOIN, RIGHT JOIN and UNION.
-- Syntax 
/*
SELECT *
FROM Table1
FULL OUTER JOIN Table2
ON Table1.Common_Column = Table2.Common_Column;
*/ 

-- Syntax for MySQL Using Left join , Right join And UNION 
/*
select * 
from table1
LEFT JOIN table2 
ON
table1.common_col = table2.common.col 

UNION

select * 
from table1
RIGHT JOIN table2 
ON
table1.common_col = table2.common.col ; 
*/ 
-- Eg 
select * 
from student 
LEFT JOIN smarks 
ON 
student.sid = smarks.sid 

UNION 

select * 
from student 
RIGHT JOIN smarks 
ON 
student.sid = smarks.sid ;

# NOTE : UNION Operator 
-- UNION combines records from multiple SELECT queries and removes duplicate records


# 5. Cross Join 

-- CROSS JOIN returns the Cartesian product of two tables.
-- In simple words, it combines every row of the first table with every row of the second table.

-- Syntax
/*
SELECT *
FROM Table1
CROSS JOIN Table2;
*/

-- Eg 
select * 
from student 
CROSS JOIN  smarks ; 

-- OUTPUT 
/* 


         student Tabl               |                 smarks Table 
         
sid                  sname               ssubject        smarks 

1                    Rahul                SQL            50 

1                    Rahul                Python         40 

2                    Priya                SQL            50 

2                    Priya                Python         40 

*/


# 6. Self Join 
-- SELF JOIN is used to join a table with itself.
-- It is useful when we want to compare records within the same table

-- Syntax 
/*
SELECT *
FROM Table1 AS A
JOIN Table1 AS B
ON A.Common_Column = B.Common_Column;
*/

-- Eg 

Select * 
From student as A 
Join student as B 
ON 
A.sid = B.sid ; 

-- OUTPUT 
-- sid, department_id, sname, scity, seligiblity, sstatus, sid, department_id, sname, scity, seligiblity, sstatus

