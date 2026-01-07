
CREATE TABLE STUDENT_DATA (
    Rno INT ,
    Name VARCHAR(50),
    City VARCHAR(50),
    DID INT
);


INSERT INTO STUDENT_DATA (Rno, Name, City, DID) VALUES
                                    (101, 'Raju', 'Rajkot', 10),
                                    (102, 'Amit', 'Ahmedabad', 20),
                                    (103, 'Sanjay', 'Baroda', 40),
                                    (104, 'Neha', 'Rajkot', 20),
                                    (105, 'Meera', 'Ahmedabad', 30),
                                    (106, 'Mahesh', 'Baroda', 10);

select * from STUDENT_DATA

CREATE TABLE DEPARTMENT (
    DID INT ,
    DName VARCHAR(50)
);

INSERT INTO DEPARTMENT (DID, DName) VALUES
                                    (10, 'Computer'),
                                    (20, 'Electrical'),
                                    (30, 'Mechanical'),
                                    (40, 'Civil');

select * from DEPARTMENT

CREATE TABLE ACADEMIC (
    Rno INT ,
    SPI DECIMAL(3,1),
    BKLOG INT,
);

INSERT INTO ACADEMIC (Rno, SPI, BKLOG) VALUES
                                    (101, 8.8, 0),
                                    (102, 9.2, 2),
                                    (103, 7.6, 1),
                                    (104, 8.2, 4),
                                    (105, 7.0, 2),
                                    (106, 8.9, 3);

select * from   ACADEMIC   


--Part – A:
--1. Display details of students who are from computer department.


 select *
from STUDENT_DATA
where DID = ( select did 
                from DEPARTMENT
                where DName='computer')
--2. Displays name of students whose SPI is more than 8.
select name
from STUDENT_DATA
where Rno in ( select Rno
                from ACADEMIC
                where SPI>8)


--3. Display details of students of computer department who belongs to Rajkot city

select *
from STUDENT_DATA
where city='rajkot' and DID = ( select did 
                from DEPARTMENT
                where DName='computer')

--4. Find total number of students of electrical department.

select count(*)
from STUDENT_DATA
where DID = ( select did 
                from DEPARTMENT
                where DName='electrical')

--5. Display name of student who is having maximum SPI.

select name
from STUDENT_DATA
where Rno = ( select Rno
                from ACADEMIC
               where spi =(select max(spi) from ACADEMIC)
                )


--6. Display details of students having more than 1 backlog.

select name
from STUDENT_DATA
where Rno in ( select Rno
                from ACADEMIC
                where BKLOG>1)



--Part – B:
--1. Display name of students who are either from computer department or from mechanical department.

select *
from STUDENT_DATA
where DID in ( select did 
                from DEPARTMENT
                where DName='computer' or DName='mechanical' )
--2. Display name of students who are in same department as 102 studying in.

select name 
from STUDENT_DATA
where did = (select did from STUDENT_DATA
                where Rno=102)

--Part – C:
--1. Display name of students whose SPI is more than 9 and who is from electrical department.

select name
from STUDENT_DATA
where Rno in ( select Rno
                from ACADEMIC
                where SPI>9) and 
                did =
                (select DID
                from DEPARTMENT
                where DName='electrical')

--2. Display name of student who is having second highest SPI.

select name
from STUDENT_DATA
where Rno = ( select top 1 Rno
                from ACADEMIC
               where spi in(select top 2 spi from ACADEMIC
               order by spi desc)order by spi  )
               
               

--3. Display city names whose students SPI is 9.2

select city 
from STUDENT_DATA
where rno = ( select Rno
                from ACADEMIC
                where SPI=9.2)

--4. Find the names of students who have more than the average number of backlogs across all students.

select name 
from STUDENT_DATA
where Rno in (select Rno
                from ACADEMIC
                    where BKLOG>(select avg(bklog)
                            from ACADEMIC
                    ))

--5. Display the names of students who are in the same department as the student with the highest SPI.

SELECT Name
FROM STUDENT_DATA
WHERE DID = (
    SELECT DID
    FROM STUDENT_DATA
    WHERE Rno = (
        SELECT Rno
        FROM ACADEMIC
        WHERE SPI = (SELECT MAX(SPI) FROM ACADEMIC)
    )
);


--SET Operators
--Part – A:
--Create below two tables as per following data.
--COMPUTER ELECTRICAL
--RollNo Name RollNo Name
--101 Ajay 105 Ajay
--109 Haresh 107 Mahesh
--115 Manish 115 Manish

CREATE TABLE COMPUTER (
    RollNo INT,
    Name VARCHAR(50)
);

INSERT INTO COMPUTER (RollNo, Name) VALUES
(101, 'Ajay'),
(109, 'Haresh'),
(115, 'Manish');

select *
from COMPUTER

CREATE TABLE ELECTRICAL (
    RollNo INT ,
    Name VARCHAR(50)
);


INSERT INTO ELECTRICAL (RollNo, Name) VALUES
(105, 'Ajay'),
(107, 'Mahesh'),
(115, 'Manish');

select *
from ELECTRICAL

--1. Display name of students who is either in Computer or in Electrical.
select name from COMPUTER union select name from ELECTRICAL

--2. Display name of students who is either in Computer or in Electrical including duplicate data.

select name from COMPUTER union all select name from ELECTRICAL

--3. Display name of students who is in both Computer and Electrical.

select name from COMPUTER
intersect
select name from ELECTRICAL


--4. Display name of students who are in Computer but not in Electrical.


select name from COMPUTER
except
select name from ELECTRICAL

--5. Display name of students who are in Electrical but not in Computer.


select name from ELECTRICAL
intersect
select name from COMPUTER

--6. Display all the details of students who are either in Computer or in Electrical.

select * from COMPUTER
union
select * from ELECTRICAL

--7. Display all the details of students who are in both Computer and Electrical.


select * from COMPUTER
intersect
select * from ELECTRICAL

--Part – B:
--Create below two tables as per following data.
--EMP_DATA CUSTOMER
--EID Name CID Name
--1 Ajay 5 Ajay
--9 Haresh 7 Mahesh
--5 Manish 5 Manish



CREATE TABLE EMP_DATA (
    EID INT ,
    Name VARCHAR(50)
);

INSERT INTO EMP_DATA (EID, Name) VALUES
(1, 'Ajay'),
(9, 'Haresh'),
(5, 'Manish');

select * from EMP_DATA

CREATE TABLE CUSTOMER (
    CID INT ,
    Name VARCHAR(50)
);


INSERT INTO CUSTOMER (CID, Name) VALUES
(5, 'Ajay'),
(7, 'Mahesh'),
(5, 'Manish');  

select * from CUSTOMER


--1. Display name of persons who is either Employee or Customer.

select name from EMP_DATA
union
select name from CUSTOMER

--2. Display name of persons who is either Employee or Customer including duplicate data.

select name from EMP_DATA
union all
select name from CUSTOMER

--3. Display name of persons who is both Employee as well as Customer.

select name from EMP_DATA
intersect
select name from CUSTOMER

--4. Display name of persons who are Employee but not Customer.

select name from EMP_DATA
except
select name from CUSTOMER

--5. Display name of persons who are Customer but not Employee.


select name from CUSTOMER
except
select name from EMP_DATA


--Part – C:
--1. Perform all the queries of Part-B but display ID and Name columns instead of Name only.
--1. Display name of persons who is either Employee or Customer.

select EID from EMP_DATA
union
select CID from CUSTOMER

--2. Display name of persons who is either Employee or Customer including duplicate data.

select EID from EMP_DATA
union all
select CID from CUSTOMER

--3. Display name of persons who is both Employee as well as Customer.

select  EID from EMP_DATA
intersect
select CID from CUSTOMER

--4. Display name of persons who are Employee but not Customer.

select  EID from EMP_DATA
except
select CID from CUSTOMER

--5. Display name of persons who are Customer but not Employee.


select  CID from CUSTOMER
except
select EID from EMP_DATA
