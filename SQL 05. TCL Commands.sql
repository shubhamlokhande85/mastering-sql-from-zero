-- 4. SQL Commands 

-- E. TCL
-- TCL Stands for Transaction Control Language 
-- It is used to manage transactions in a database
-- TCL Operations 
-- 1.COMMIT
-- 2.ROLLBACK 
-- 3.SAVEPOINT 

# Short 

/*
Command      Meaning           Purpose

COMMIT       Save             -Permanently saves transaction changes

ROLLBACK     Undo             -Undoes uncommitted transaction changes

SAVEPOINT    Checkpoint       -Creates a point to roll back to
*/


# Transaction
-- A transaction is a group of one or more SQL operations performed together as a single unit.
-- Syntax :
/* 
START TRANSACTION ;   

-- queries & commands 
.
.
commit ; 


*/ 



-- It is used when when we have to perform TCL commands
-- Its End with COMMIT ; command 


-- 1.COMMIT 
-- COMMIT is used to permanently save the changes made during a transaction in the database.
-- It is used at the end of the query 

#Eg

-- Creating a Database 

Create database sqltcl ; 
Use sqltcl ; 

-- Creating table to Perfrom TCL commands 

Create table Employee (
eid int , 
ename char(45) , 
esalary  int , 
ecity varchar(45) ) ; 

-- Inseting Data Into employee table 

Insert into Employee (eid , ename , esalary , ecity ) 
values  
(1, "Sam" , 45000, "New York" ) , 
(2, "Tom" , 50000, "California" ) , 
(3, "Alex" , 400000, "Florida" );

# Eg . Commit 

 start transaction; 
 
-- First update
UPDATE Employee
SET esalary = 55000
WHERE eid = 1;

COMMIT;

-- checking first updated and saved data - from esalary

SELECT * FROM Employee WHERE eid = 1;

-- Output 
# 1	Sam	55000	New York

-- To check transaction saved or not 

-- Start a new transaction

START TRANSACTION;

-- Second update but not commited 
UPDATE Employee
SET esalary = 60000
WHERE eid = 1;

-- Checking updated data before rollback
SELECT * FROM Employee WHERE eid = 1;

-- Output 
# 1	Sam	60000	New York

-- Undo second update
ROLLBACK;

-- Checking  after rollback
SELECT * FROM Employee WHERE eid = 1;

-- Final Output 
# 1	Sam	55000	New York




-- 2. ROLLBACK 
--  ROLLBACK is used to undo changes made during the current transaction that have not yet been committed.
-- Sytax : ROLLBACK ; 
-- It is used after commit command 

# Eg 

-- Commiting a esalary of employee 3 

start transaction ; 

-- Fist Updatae 

update employee 
set esalary = 70000
where eid =3 ; 
commit;

-- Checking valaue before updating 
select * from employee where eid = 3  ; 
-- Output 
# 3	Alex	70000	Florida

-- Starting Transaction 
START TRANSACTION ;

-- Second Update 
update employee 
set esalary = 80000
where eid = 3; 

-- befor rollback checking not commited updated values 
select * from employee where eid = 3; 
-- Output 
# 3	Alex	80000	Florida

-- Now Using Rollback to Get previous commited changes 

rollback; 

-- Now Checking those commited value 
select * from employee where eid =3;
-- Output 
# 3	Alex	70000	Florida




-- 3.SAVEPOINT 
/*
-- SAVEPOINT is used to create a point inside a transaction so that we can roll back to that particular 
   point instead of undoing the entire transaction.
-- It used like parameter 
-- Syntax : SAVEPOINT Parameter_name ; 

*/

# Eg 

start transaction; 

-- first update - updating city of eid = 1 
update employee 
set ecity = "Chicago" 
where eid = 1; 
savepoint point1;

-- Second update - updating city of eid = 2 
update employee 
set ecity = "Maimi" 
where eid = 2 ; 
savepoint point2;
 
-- Thrid update - updating city of eid = 3 
update employee 
set ecity = "Ohio"
where eid = 3 ;  

-- befor rollback checking update values 
select * from employee ;
-- Output 
/* 
1	Sam	55000	San Fransisco
2	Tom	50000	California
3	Alex	70000	Florida
*/ 

-- Look carefully the at third update query im didn't add savepoint at end of the query 

-- so now i want to undone the third update 
-- Syntax : ROLLBACK TO savepoint_name ; 

-- so here third update undone by using savepoint parameter
ROLLBACK TO point2 ; 

select * from employee ; 
-- Output
/* 
1	Sam	55000	Chicago
2	Tom	50000	Maimi
3	Alex	70000	Florida
*/
-- here 
-- we can save permenently using commit 
commit; 





 








