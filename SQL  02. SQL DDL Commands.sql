-- 4. SQL Commands 

-- Types of Commands 
-- DDL 
-- DML 
-- DQL 
-- DCL
-- TCL 


-- A. DDL 
-- DDL Stands for Data Defination Language
-- DDL Work With Structure of Database & Table 
-- Used to create or modify database structures.

-- DDL Operations 
-- a. CREATE 
-- b. USE 
-- c. ALTER 
-- d. RENAME 
-- e. TRUNCATE 
-- f. DROP 


-- a. CREATE 

-- CREATE Is used for create database and table 
-- Syntax in Case of Database  : CREATE DATABASE database_name ; 
-- Syntax in Case Of Table  :  CREATE TABLE table_name (col_nam Dtype , Col_nam Dtype...Col_Nam..N Dtype) ;

# Eg .1 
# Creating Database 

CREATE DATABASE sqldb; 


-- b. USE

-- Use used for to select Database 
-- Syntax : USE database _Name ;

# Eg .1 
# Using created database 

USE sqldb ; 

# Here we creating table so we have to use again CREATE DDL Command for it 
# a. CREATE  

# Eg.2

# Creating table 

create table Empolyee (
Empid int primary key , 
Ename varchar(45) , 
designation  varchar(45),
 Esalary bigint ,Ecity char(30)
 );


# IMP - Special Case
-- DESC 
-- DESC - DESC Stand for describe 
-- Ii is uesd for table structure inspections 
# Eg
desc Empolyee;


-- c. ALTER 

-- alter used for to change structure of table 

-- Types of ALTER 
# I .  Add Column
# II . Drop Column 
# III. Rename Column 
# IV . Modify Column (data type ) 
# V .  Rename Table
# VI.  Add Constraint
# VII. Drop Constrant

# I .  Add Column 
-- It is used for add column in table 
-- Syntax : ALTER TABLE table_name ADD column_name datatype;
-- Eg 
ALTER Table Empolyee
Add Column  Edept varchar(50) ; 

# To Check New Column Add or Not 
desc Empolyee;


# II . Drop Column 
-- it is used for delete column from table 
-- Syntax : ALTER TABLE table_name DROP COLUMN column_name;
-- Eg 
ALTER Table Empolyee 
drop Column  Edept ; 

# To Check existing Column removed or Not 
desc Empolyee;

# III . Rename Column (Change) 
-- It is used for rename columns name and change datatype of column 
-- Syntax : ALTER TABLE table_name CHANGE old_column_name new_column_name new_datatype;
-- Syntax : ALTER TABLE table_name RENAME COLUMN old_name TO new_name;
-- Eg 

ALTER TABLE Empolyee
CHANGE designation Edesignation char(30);

# To Check existing Column name changed or Not 
desc Empolyee;


# IV . Modify Column ( Changing Dtype) 
-- It is used for to change datatype of column 
-- Syntax :  ALTER TABLE table_name MODIFY column_name new_datatype;

-- Eg
ALTER TABLE Empolyee 
modify ename char(30) ; 

# To Check existing Column datatype changed or Not 
desc Empolyee;

# V. Rename Table 
-- It used for to change table name 
-- Syntax :  ALTER TABLE Old_Table_name RENAME TO New_Table_Name ;

-- Eg 
ALTER TABLE Empolyee RENAME TO EMP ; 
# To Check existing Table Name changed or Not 
desc Empolyee; # It will raise Error 
desc EMP ; # It will show table 


# VI.  Add Constraint
-- It is used for add constraints to existing column 
-- Syntax : ALTER TABLE table_name ADD CONSTRAINT constraint_name constraint_type (column_name);

-- Eg 
ALTER TABLE EMP ADD CONSTRAINT Unique_emp UNIQUE (Ename) ; 

# To Check Constriant add  or not in existing column 
desc EMP ;

# VII.  Drop Constraint
-- It is used for drop constraints from existing column 
-- Syntax : ALTER TABLE table_name DROP CONSTRAINT constraint_name;

-- Eg 
ALTER TABLE EMP DROP CONSTRAINT Unique_emp;

# To Check Constriant Dropped or not in existing column 
desc EMP ;



-- d. RENAME 

-- RENAME is a DDL operation used to change the existing name of a database object, such as a table.
-- Syntax : RENAME TABLE old_table_name TO new_table_name ;
-- Eg 
RENAME TABLE EMP TO EMP1;

# To Check Table Name Change or Not 
DESC EMP;
DESC EMP1;




-- e. TRUNCATE 

-- It is used to delete row data from table 
-- but this command does not delete structure of table 
-- Eg 
# Inseting data into EMP1 Table 

insert into EMP1 
(Empid, ename , Edesignation , Esalary , Ecity )
values 
(1,"SHUBHAM" , "DA" ,50000, "PUNE" ) ,
(2,"VAISHANAVI" , "DE" ,70000, "MUMBAI" ) ;

# TO Check data inserted or not 
select * from EMP1;

Truncate EMP1;

# TO Check row data remove or not and structure is intact or not 
select * from EMP1;




-- f. DROP 

-- It is used to delete database and table structure and also tables entire data permanantaly 
-- Syntax : DROP  DATABASE  Database_name ; 
-- Syntax : DROP  TABLE Table_name ; 
-- Eg 

DROP Table EMP1 ; 

# To Check EMP1 Table is exist or not 
DESC EMP1; 
# 0	46	01:24:11	DESC EMP1	Error Code: 1146. Table 'sqldb.emp1' doesn't exist	0.000 sec

DROP DATABASE sqldb;

# To Check sqldb database is exist or not 

show databases ;

-- OR 

USE sqldb ;
# 0	48	01:25:56	USE sqldb	Error Code: 1049. Unknown database 'sqldb'	0.000 sec



