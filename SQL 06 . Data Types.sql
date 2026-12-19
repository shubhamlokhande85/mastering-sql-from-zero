-- 5 . Data Types in SQL


/* 
SQL data types define the type of data that can be stored in a table's columns.
They specify whether a column stores numbers, text, dates, or other values
 */ 
 
 # Data Types 
 /* 
 1. Numeric 
 2. String
 3. Date & Time 
 4. Boolean 
 5. Binary 
 */
 
 -- 1. Numeric 
 -- This Data type stores numbers 
 
 /*
Data Type          Description                               Example

INT                Stores whole numbers                      100

SMALLINT           Stores small whole numbers                25

BIGINT             Stores large whole numbers                987654

DECIMAL(p,s)       Stores exact decimal values               125.50

FLOAT              Stores approximate decimal values         12.56

REAL               Stores approximate floating-point values  15.75
 */
 
 
 -- String 
 -- This data types stores text and characters 
 
 /*
Data Type           Description                        Example
  
CHAR(n)             Fixed-length string               'ABC'

VARCHAR(n)          Variable-length string            'Rahul'

TEXT                Stores large amounts of text      'Hello World'
 
 */

-- 3. Date & Time 
-- This Data Type is Used to store dates and time values.

/*
Data Type              Description                                                 Example

DATE                  Stores date                                                  '2026-12-19'

TIME                  Stores time                                                  '10:30:00'

DATETIME              Stores date and time                                         '2026-12-19 10:30:00'

TIMESTAMP             Stores date and time, with database-specific behavior        '2026-12-19 10:30:00

*/




-- 4 . Boolean 
-- This Data Types is Used to store True or False values 

/* 

Data Type              Description                 Example

Boolean                Stores True & False         True 

*/

-- Binary 
-- Used to store binary data such as images, files, and other binary information.

/*

Data Type          Description

BINARY(n)          Fixed-length binary data

VARBINARY(n)       Variable-length binary data

BLOB               Stores large binary objects

*/


-- Example 
Create Database sqlmastery ; 

use sqlmastery ; 

Create Table Employee (
Empid INT ,                          -- Numeric 
Name VARCHAR(45) ,                   -- String 
Joining_Date_and_Time DATETIME,      -- Date & Time 
Is_Active BOOLEAN ) ;                -- Boolean 

Insert Into Employee  values ( 
1, "Shubham" , now() , True ) ;

-- To Check data types and values 

desc Employee ;

-- Output 
/* 
Field	                Type        Null	
Empid                 	int	        YES	
Name	                varchar(45)	YES	
Joining_Date_and_Time	datetime	YES	
Is_Active	            tinyint(1)	YES	
      
*/ 

Select * from Employee ;
-- Output 
/*
 	Empid	Name	 Joining_Date_and_Time	Is_Active
	1	    Shubham	 2026-12-19 21:45:27	1
    
*/ 

