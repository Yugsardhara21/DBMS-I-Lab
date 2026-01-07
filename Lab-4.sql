USE CSE_3A_272
--Select into Operation
--Part � A:
--Create table as per following.
--CRICKET
--Name City Age
--Sachin Tendulkar Mumbai 30
--Rahul Dravid Bombay 35
--M. S. Dhoni Jharkhand 31
--Suresh Raina Gujarat 30

CREATE TABLE CRICKET(NAME VARCHAR(50),
					 CITY VARCHAR(50),
					 AGE INT);

INSERT INTO CRICKET VALUES('Sachin Tendulkar', 'Mumbai', 30),
						   ('Rahul Dravid',' Bombay', 35),
						   ('M. S. Dhoni' ,'Jharkhand' ,31),
						   ('Suresh Raina', 'Gujarat' ,30);

SELECT *
FROM CRICKET

--1. Create table Worldcup from cricket with all the columns and data.

SELECT * 
INTO WORLDCUP
FROM CRICKET

SELECT *
FROM WORLDCUP

--2. Create table T20 from cricket with first two columns with no data.

SELECT  NAME,CITY
INTO T20
FROM CRICKET
WHERE 2=0

SELECT *
FROM T20

--3. Create table IPL From Cricket with No Data.

SELECT *
INTO IPL
FROM CRICKET
WHERE 3=0

SELECT *
FROM IPL

--4. Select players who are either older than 30 and from 'Mumbai' or exactly 31 years old and not from
--'Bombay', and insert them into a new table PLAYER.

SELECT *
INTO PLAYER 
FROM CRICKET
WHERE (AGE>30 AND CITY='MUMBAI') OR (AGE=31 AND CITY!='BOMBAY')
DROP TABLE PLAYER

SELECT *
FROM PLAYER

--5. Select players whose age is a prime number or their city belongs to India Country, and insert them into
--a new table PLAYER_INFO. (Consider Cricketer age between 18 to 55)

SELECT *
INTO PLAYER_INFO
FROM CRICKET
WHERE (AGE IN('19','23','29','31','37','41','43','47','53')) OR (CITY IN ('MUMBAI','BOMBAY','JHARKHAND','GUJARAT'))

SELECT *
FROM PLAYER_INFO

DROP TABLE PLAYER_INFO

--6. Select players whose age is a multiple of 5 and insert them into a new table PLAYER_DATA.

SELECT *
INTO PLAYER_DATA
FROM CRICKET
WHERE AGE%5=0

SELECT *
FROM PLAYER_DATA

--7. Insert the cricketer into IPL table whose city is �Jharkhand�

INSERT INTO IPL
SELECT *
FROM CRICKET
WHERE CITY='JHARKHAND'

SELECT *
FROM IPL


--Part � B:
--Create table as per following.
--EMPLOYEE
--Name City Age
--Jay Patel Rajkot 30
--Rahul Dave Baroda 35
--Jeet Patel Surat 31
--Vijay Raval Rajkot 30

CREATE TABLE EMPLOYEE(NAME VARCHAR (50),
					  CITY VARCHAR (50),
					  AGE INT );

INSERT INTO EMPLOYEE VALUES ('Jay Patel ','Rajkot ',30),
						    ('Rahul Dave ','Baroda ',35),
							('Jeet Patel' ,'Surat ',31),
							('Vijay Raval' ,'Rajkot' ,30);

SELECT *
FROM EMPLOYEE

--1. Create table Employee_detail from Employee with all the columns and data.

SELECT *
INTO EMPLOYEE_DETAIL
FROM EMPLOYEE

SELECT *
FROM EMPLOYEE_DETAIL

--2. Create table Employee_data from Employee with first two columns with no data.

SELECT *
INTO EMPLOYEE_DATA
FROM EMPLOYEE
WHERE '2'='0'



SELECT *
FROM EMPLOYEE_DATA

--3. Create table Employee_info from Employee with no Data

SELECT *
INTO EMPLOYEE_INFO
FROM EMPLOYEE
WHERE '2'='0'

SELECT *
FROM EMPLOYEE_INFO


--Part � C:
--Perform following queries on Employee table.
--1. Insert the Data into Employee_info from Employee whose CITY is Rajkot

INSERT INTO EMPLOYEE_INFO
SELECT *
FROM EMPLOYEE
WHERE CITY='RAJKOT'

SELECT *
FROM EMPLOYEE_INFO

--2. Insert the Data into Employee_info from Employee whose age is more than 32

INSERT INTO EMPLOYEE_INFO
SELECT *
FROM EMPLOYEE
WHERE AGE>32

SELECT *
FROM EMPLOYEE_INFO



--Part � A:
--From the above given tables perform the following queries (UPDATE Operation):
--1. Update deposit amount of all customers from 3000 to 5000. (Use Deposit Table)

UPDATE DEPOSIT
SET AMOUNT=5000
WHERE AMOUNT=3000
	
SELECT *
FROM DEPOSIT

--2. Change branch name of ANIL from VRCE to C.G. ROAD. (Use Borrow Table)

UPDATE BORROW
SET BNAME='C.G.ROAD'
WHERE CNAME='ANIL' AND BNAME='VRCE'

SELECT *
FROM BORROW

--3. Update Account No of SANDIP to 111 & Amount to 5000. (Use Deposit Table)

UPDATE DEPOSIT
SET ACTNO=111,AMOUNT=5000
WHERE CNAME='SANDIP'

SELECT *
FROM DEPOSIT

--4. Update amount of KRANTI to 7000. (Use Deposit Table)

UPDATE DEPOSIT
SET AMOUNT=7000
WHERE CNAME='KRANTI'

SELECT *
FROM DEPOSIT

--5. Update branch name from ANDHERI to ANDHERI WEST. (Use Branch Table)

UPDATE  BRANCH
SET BNAME='ANDHERI WEST'
WHERE BNAME='ANDHERI'

SELECT *
FROM BRANCH

--6. Update branch name of MEHUL to NEHRU PALACE. (Use Deposit Table)

UPDATE DEPOSIT
SET BNAME='NEHRU PALACE'
WHERE CNAME='MEHUL'

SELECT *
FROM DEPOSIT

--7. Update deposit amount of all depositors to 5000 whose account no between 103 & 107. (Use Deposit
--Table)

UPDATE DEPOSIT
SET AMOUNT=5000
WHERE ACTNO BETWEEN 103 AND 107

SELECT *
FROM DEPOSIT

--8. Update ADATE of ANIL to 1-4-95. (Use Deposit Table)

UPDATE DEPOSIT
SET ADATE='1995-04-01'
WHERE CNAME='ANIL'

SELECT *
FROM DEPOSIT


--9. Update the amount of MINU to 10000. (Use Deposit Table)

UPDATE DEPOSIT
SET AMOUNT=10000
WHERE CNAME='MINU'

SELECT *
FROM DEPOSIT


--10. Update deposit amount of PRAMOD to 5000 and ADATE to 1-4-96 (Use Deposit Table)

UPDATE DEPOSIT
SET AMOUNT=5000,ADATE='1994-04-01'
WHERE CNAME='PRAMOD'

SELECT *
FROM DEPOSIT


--PART-B

--1 Give 10% Increment in Loan Amount. (Use Borrow Table)

UPDATE BORROW SET AMOUNT=AMOUNT*1.1

--2 Customer deposits additional 20% amount to their account, update the same. (Use Deposit Table)
UPDATE DEPOSIT SET AMOUNT=AMOUNT*1.2

--PART-C
--1 Update amount of loan no 321 to NULL. (Use Borrow Table)
UPDATE BORROW SET AMOUNT=NULL WHERE LOANNO=321

--2 Update branch name of KRANTI to NULL (Use Borrow Table)
UPDATE BORROW SET BNAME=NULL WHERE CNAME='KRANTI'

--3 Display the name of borrowers whose amount is NULL. (Use Borrow Table)
SELECT CNAME FROM BORROW WHERE AMOUNT IS NULL

--4 Display the Borrowers whose having branch. (Use Borrow Table)
SELECT * FROM BORROW WHERE BNAME <> NULL

--5 Update the Loan Amount to 5000, Branch to VRCE & Customer Name to Darshan whose loan no is 481.(Use Borrow Table)
UPDATE BORROW SET AMOUNT=5000,BNAME='VRCE',CNAME='DARSHAN' WHERE LOANNO=481

--6 Update the Deposit table and set the date to 01-01-2021 for all the depositor whose amount is less than 2000.
UPDATE DEPOSIT SET ADATE='2021-01-01' WHERE AMOUNT<2000

--7 Update the Deposit table and set the date to NULL & Branch name to �ANDHERI whose Account No is 110.
UPDATE DEPOSIT SET ADATE=NULL,BNAME='ANDHERI' WHERE ACTNO=110