-- 4. SQL Commands 

-- B.DML

-- DML Stands for Data Manipulation Language 
-- DML Used For data modification in the specific Table 
-- DML Operations (IUD - IUD stands for Insert , Update , Delete Operations ) 
# a. Insert 
# b. Update 
# c. Delete 

# a. INSERT 

-- Insert DML command is used for insert data into tables records(Rows) 
-- Syntax : 
/*
 INSERT INTO Table_Name 
         ( Col_nm1,Col_nm2,...Col_nmN)
 	Values 
         (Value1 ,Value2, ..valueN),
		 (Value1 ,Value2, ..valueN),
	  ...(ValueN1,ValueN2,...ValueNN) ; 
*/ 

# Eg 
Create Database SQLDML ; 
Use SQLDML ; 
Create table EMP2 (Eid  int, Ename char(50), Edept char(50), Esalary char(50));


INSERT INTO EMP2 (Eid,Ename,Edept,Esalary) 
values 
(1,'Shubham' , 'IT ' , 50000) , 
(2, 'Bhiru' , 'IT',60000) , 
(3, 'Abhishek' , 'HR' , 50000);


# To Check Data inserted or Not 
Select * from EMP2;


-- b. UPDATE 
-- UPDATE Command is Used For Update Data from the Tables Records based on Conditon

-- Syntax :  For Single column Update

/* UPDATE Table_name 
   SET Col_name = New_Value
   WHERE Condition ; 

*/

-- Syntax :  For Multiple column Update

/*
UPDATE Table_name 
SET Col_name1 = New_Value , 
	Col_name2 = New_Value ,
 ...Col_nameN = New_ValueN 
 Where Condition ; 
       
*/


# Eg 1.- For Single column Update

Update EMP2
SET Edept = "Finance" 
Where Eid  = 2 ; 

# To Check Value Update or not From Edept column 

select * from EMP2 where Eid = 2;
 


# Eg . For Multiple Column Updates 

Update EMP2 
Set Edept = "IT " ,
    Esalary = 75000
Where Eid = 2 ;

# To Check Values Update or not From Edept , Esalary columns 

select * from EMP2 where Eid = 2;


-- c. DELETE 
-- DELETE DML Command Used for delete records from the tables based on condition 
-- Syntax 
/* 
DELETE Table_name 
FROM Table_name 
Where Condition ; 

*/

DELETE EMP2 
FROM EMP2
WHERE Eid = 3 ;

# To Check record deleted or not From EMP2 Table  

select * from EMP2 ;


-- C . DQL 
-- DQL Stands For Data Query Language 
-- DQL used for to read data from table
-- DQL Operations (SELECT ) 

-- a. SELECT 
-- SELECT Is used for retrive data from specific table and also based on specific conditions 
-- Eg .1 
Select * from EMP2;

-- Eg .1 
Select * from EMP2 
Where Eid = 2;
