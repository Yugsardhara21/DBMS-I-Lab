-- Math functions 
-- Part – A: 
-- 1. Display the result of 5 multiply by 30. 

SELECT 5 * 30 AS Result;

-- 2. Find out the absolute value of -25, 25, -50 and 50.
  SELECT  ABS(-25) AS AbsValue1, 
    ABS(25) AS AbsValue2, 
    ABS(-50) AS AbsValue3, 
    ABS(50) AS AbsValue4;

-- 3. Find smallest integer value that is greater than or equal to 25.2, 25.7 and -25.2. 
SELECT CEILING(25.2) AS SmallestInt1, 
       CEILING(25.7) AS SmallestInt2, 
       CEILING(-25.2) AS SmallestInt3;
    
-- 4. Find largest integer value that is smaller than or equal to 25.2, 25.7 and -25.2. 
SELECT FLOOR(25.2) AS LargestInt1, 
       FLOOR(25.7) AS LargestInt2, 
       FLOOR(-25.2) AS LargestInt3;

-- 5. Find out remainder of 5 divided 2 and 5 divided by 3. 
SELECT 5%2 AS R1, 
       5%3 AS R2;

-- 6. Find out value of 3 raised to 2nd power and 4 raised 3rd power. 
SELECT POWER(3, 2) AS P1, 
       POWER(4, 3) AS P2;

-- 7. Find out the square root of 25, 30 and 50.
SELECT SQRT(25) AS Sqrt1, 
       SQRT(30) AS Sqrt2, 
       SQRT(50) AS Sqrt3; 

-- 8. Find out the square of 5, 15, and 25. 
SELECT SQUARE(5) AS Square1, 
       SQUARE(15) AS Square2, 
       SQUARE(25) AS Square3;

-- 9. Find out the value of PI. 
SELECT PI() AS PiValue;

-- 10. Find out round value of 157.732 for 2, 0 and -2 decimal points.
SELECT ROUND(157.732, 2) AS Round2, 
       ROUND(157.732, 0) AS Round0, 
       ROUND(157.732, -2) AS RoundNeg2; 

-- 11. Find out exponential value of 2 and 3. 
SELECT EXP(2) AS Exp2, 
       EXP(3) AS Exp3;

-- 12. Find out logarithm having base e of 10 and 2. 
SELECT LOG(10) AS Log10, 
       LOG(2) AS Log2;

-- 13. Find out logarithm having base b having value 10 of 5 and 100. 
SELECT LOG(5) / LOG(10) AS LogBase10_5, 
       LOG(100) / LOG(10) AS LogBase10_100;

-- 14. Find sine, cosine and tangent of 3.1415. 
SELECT SIN(3.1415) AS SinValue, 
       COS(3.1415) AS CosValue, 
       TAN(3.1415) AS TanValue;

-- 15. Find sign of -25, 0 and 25. 
SELECT SIGN(-25) AS SignNeg25, 
       SIGN(0) AS Sign0, 
       SIGN(25) AS Sign25;

-- 16. Generate random number using function. 
SELECT RAND() AS RandomNumber;


-- Part – B: 

CREATE TABLE EMP_MASTER(
    EMPNO INT,
    EMPNAME VARCHAR(10),
    JOININGDATE DATE,
    SALARY DECIMAL(7,2),
    COMMISSION INT,
    CITY VARCHAR(15),
    DEPTCODE VARCHAR(5)
);

INSERT INTO EMP_MASTER VALUES (101, 'Keyur',  '2002-01-05', 12000.00, 4500, 'Rajkot',     '3@g');
INSERT INTO EMP_MASTER VALUES (102, 'Hardik', '2004-02-15', 14000.00, 2500, 'Ahmedabad',  '3@');
INSERT INTO EMP_MASTER VALUES (103, 'Kajal',  '2006-03-14', 15000.00, 3000, 'Baroda',     '3-GD');
INSERT INTO EMP_MASTER VALUES (104, 'Bhoomi', '2005-06-23', 12500.00, 1000, 'Ahmedabad',  '1A3D');
INSERT INTO EMP_MASTER VALUES (105, 'Harmit', '2004-02-15', 14000.00, 2000, 'Rajkot',     '312A');

-- 1. Display the result of Salary plus Commission. 
SELECT EMPNO,EMPNAME,SALARY,COMMISSION,(SALARY + COMMISSION) AS RESULT
FROM EMP_MASTER

-- 2. Find smallest integer value that is greater than or equal to 55.2, 35.7 and -55.2. 
SELECT FLOOR(55.2) AS A1,
       FLOOR(35.7) AS A2,
       FLOOR(-55.2) AS A3

-- 3. Find largest integer value that is smaller than or equal to 55.2, 35.7 and -55.2. 
SELECT CEILING(55.2) AS A1,
       CEILING(35.7) AS A2,
       CEILING(-55.2) AS A3

-- 4. Find out remainder of 55 divided 2 and 55 divided by 3. 
SELECT 55 % 2 AS R1,
       55 % 3 AS R2

-- 5. Find out value of 23 raised to 2nd power and 14 raised 3rd power.
SELECT POWER(23,2) AS P1,
       POWER(14,3) AS P2


--Part – C:

--1. Retrieve the details of employees whose total earnings (Salary + Commission) are greater than 15000.

SELECT Salary+Commission as result
from EMP_MASTER
where Salary+Commission>15000

--2. Find the details of employees whose commission is more than 25% of their salary.

SELECT *
from EMP_MASTER
where Commission > Salary*(.25)

--3. List the employees who joined before 2005 and whose total earnings (Salary + Commission) are greater
--than 15000.

SELECT *
from EMP_MASTER
where Salary+Commission>15000 and JoiningDate<'2005-01-01'

--4. Find employees whose total earnings (Salary + Commission) are at least double their salary.

SELECT *
from EMP_MASTER
where (Salary+Commission)>=2*(Salary)


--String functions


--Part – A:


--1. Find the length of following. (I) NULL (II) ‘ hello ’ (III) Blank

SELECT LEN(NULL),LEN(' hello '),LEN(' ')

--2. Display your name in lower & upper case.

SELECT LOWER('Yug'),UPPER('Sardhara')

--3. Display first three characters of your name.

SELECT SUBSTRING('Yugsardhara',0,4)

--4. Display 3rd to 10th character of your name.

SELECT SUBSTRING('Yug Sardhara',3,11)

--5. Write a query to convert ‘abc123efg’ to ‘abcXYZefg’ & ‘abcabcabc’ to ‘ab5ab5ab5’ using REPLACE.

SELECT REPLACE('abc123efg','123','XYZ') , REPLACE('ab5ab5ab5','c','5')

--6. Write a query to display ASCII code for ‘a’,’A’,’z’,’Z’, 0, 9.

SELECT ASCII('a'),ASCII('A'),ASCII('z'),ASCII('Z'),ASCII(0),ASCII(5)

--7. Write a query to display character based on number 97, 65,122,90,48,57.

select CHAR(97),CHAR(65),CHAR(122),CHAR(90),CHAR(48),CHAR(57)

--8. Write a query to remove spaces from left of a given string ‘hello world ‘.

select LTRIM('  hello world')

--9. Write a query to remove spaces from right of a given string ‘ hello world ‘.

select RTRIM('hello world  ')

--10. Write a query to display first 4 & Last 5 characters of ‘SQL Server’.

SELECT LEFT('SQL Server',4),LEFT('SQL Server',5)

--11. Write a query to convert a string ‘1234.56’ to number (Use cast and convert function).

SELECT CAST('1234.56' AS DECIMAL(6,2)),CONVERT(DECIMAL(6,2),'1234.56')

--12. Write a query to convert a float 10.58 to integer (Use cast and convert function).

SELECT CAST(10.25 AS INT),CONVERT(INT,10.58) 

--13. Put 10 space before your name using function.

SELECT SPACE(15) + 'Yug'

--14. Combine two strings using + sign as well as CONCAT ().

SELECT CONCAT('Yug','Sardhara') , 'Yug'+'Sardhara'

--15. Find reverse of “Darshan”.

SELECT REVERSE('DARSHAN') 
--16. Repeat your name 3 times.

SELECT REPLICATE('Yug',3)