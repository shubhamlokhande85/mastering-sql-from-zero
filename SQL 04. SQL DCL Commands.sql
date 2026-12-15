-- 4. SQL Commands 

-- D.DCL 
-- DCL Stands for Data Control Language 
-- DCL Is used to control Access and Premissions in Database 
-- DCL Operations 
-- 1. GRANT 
-- 2. REVOKE 

# Before Diving into DCL We have to Create New Database User And Password For it 
-- Syntax : 
/* 
CREATE USER  'user_name'
IDENTIFIED BY 'password' ;
*/ 


-- Creating new user and password for it 

CREATE USER  'teacher1'@'localhost'
IDENTIFIED BY 'teachers@1234' ;

-- Creating database for operations 

Create database sqldcl ; 
Use sqldcl ; 

-- Creating table to Perfrom DCL commands 

Create table student (
sid int , 
sname char(45) , 
sclass int , 
scity varchar(45) ) ; 

-- Inseting Data Into Student table 

Insert into student (sid , sname , sclass , scity ) 
values  
(1, "Sam" , 4, "New York" ) , 
(2, "Tom" , 5, "California" ) , 
(3, "Alex" , 4, "D.C" );


-- 1. GRANT 
-- GRANT is used to give permission to a user to access or perform operations on a database
-- Syntax :
/* 
GRANT privilege_name
ON table_name
TO user_name;

where , 

Keyword                  Meaning

GRANT                   Give permission
privilege_name    -     What permission to give(SELECT , UPDATE , INSERT , DELETE ) 
ON                -     On which table
table_name        -     Name of the table
TO                -     To whom
user_name         -     User receiving permission

*/

# Eg 
select * from student;

-- Output 
/*
1	Sam	    4	New York
2	Tom	    5	California
3	Alex	4	D.C
*/

GRANT SELECT 
ON student 
TO 'teacher1'@'localhost' ; 

-- To check whichc premissions we grant for user  
-- Syntax : 
-- SHOW GRANTS FOR User_name ; 

show grants for 'teacher1'@'localhost' ;

-- Output 
/* 
GRANT USAGE ON *.* TO `teacher1`@`localhost`
GRANT SELECT ON `sqldcl`.`student` TO `teacher1`@`localhost`
*/ 


-- 2. REVOKE 
-- In SQL REVOKE DCL Command is used to take back premission that we previously granted to user
-- Syntax : 
/*
REVOKE privilege_name
ON table_name
FROM user_name;

where , 
Keyword          General meaning

REVOKE          - Take back or remove permission
privilege_name  - Which permission should be removed
ON              - Specifies the database object(On which table) 
table_name      - On which table the permission is removed
FROM            - Specifies whose permission is removed
user_name       - Name of the user losing the permission
*/

#Eg 
REVOKE SELECT 
ON student 
FROM 'teacher1'@'localhost' ; 

# To check the premission denied or removed from the user 
show grants for 'teacher1'@'localhost' ;

-- Output 
/*
GRANT USAGE ON *.* TO `teacher1`@`localhost`
*/ 

-- Proccess to Test This premissions, we have to create new test connection 

/* 
Create Connection in MySQL Workbench 

Open MySQL Workbench.

Click the (+) icon beside MySQL Connections.

Enter the following details:

Connection Name:   Teacher Connection
Hostname:          localhost
Port:              3306
Username:          teacher1
Password:          teachers@1234

Click Test Connection.

If successful, click OK to save.

Double-click Teacher Connection to open it.

Now execute the permitted commands in SQL Editor.

*/ 

-- In Teacher1 connnection Editor run this command 

use sqldcl; 
show grants for 'teacher1'@'localhost';
select * from student;