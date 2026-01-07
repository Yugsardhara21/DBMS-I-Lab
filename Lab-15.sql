--Part � A: 
-- Q1. Create table STU_MASTER with constraints:
-- 1. SPI must not be more than 10
-- 2. Bklog must not be less than 0
-- 3. Branch default value = 'GENERAL'
CREATE TABLE STU_MASTER(
    RNO INT PRIMARY KEY,
    NAME VARCHAR(20),
    BRANCH VARCHAR(20) DEFAULT 'GENERAL',
    SPI DECIMAL(4,2) CHECK(SPI <= 10),
    BKLOG INT CHECK(BKLOG >= 0)
);

INSERT INTO STU_MASTER VALUES 
(101, 'Raju', 'CE', 8.80, 0),
(102, 'Amit', 'CE', 2.20, 3),
(103, 'Sanjay', 'ME', 1.50, 6),
(104, 'Neha', 'EC', 7.65, 0),
(105, 'Meera', 'EE', 5.52, 2),
(106, 'Mahesh', DEFAULT, 4.50, 3);

SELECT * FROM STU_MASTER;

-- Q4. Try to update SPI of Raju from 8.80 to 12 (should fail)
UPDATE STU_MASTER
SET SPI = 12
WHERE NAME = 'Raju';


-- Q5. Try to update Bklog of Neha from 0 to -1 (should fail)
UPDATE STU_MASTER
SET BKLOG = -1
WHERE NAME = 'Neha';

--Part-B

-- Q1. Create tables: Dept_details, City_details, Emp_details with validation
CREATE TABLE Dept_details (
    Did INT PRIMARY KEY,
    Dname VARCHAR(50) NOT NULL
);

CREATE TABLE City_details (
    Cid INT PRIMARY KEY,
    Cname VARCHAR(50) NOT NULL
);

CREATE TABLE Emp_details (
    Eid INT PRIMARY KEY,
    Ename VARCHAR(50) NOT NULL,
    Did INT,
    Cid INT,
    Salary DECIMAL(10,2) CHECK (Salary >= 0),
    Experience INT CHECK (Experience >= 0),
    FOREIGN KEY (Did) REFERENCES Dept_details(Did),
    FOREIGN KEY (Cid) REFERENCES City_details(Cid)
);


-- Q2. Try to insert records that violate validation
-- Invalid Salary (negative value)
INSERT INTO Emp_details VALUES (201, 'Arjun', 1, 1, -5000, 3);

-- Invalid Experience (negative value)
INSERT INTO Emp_details VALUES (202, 'Rohit', 1, 1, 30000, -2);

-- Invalid Dept foreign key
INSERT INTO Emp_details VALUES (203, 'Sneha', 99, 1, 25000, 4);

--Part-C

-- Q1. Create tables as per schema
CREATE TABLE Country (
    Cid INT PRIMARY KEY,
    Cname VARCHAR(50) NOT NULL
);

CREATE TABLE State (
    Sid INT PRIMARY KEY,
    Sname VARCHAR(50) NOT NULL,
    Cid INT,
    FOREIGN KEY (Cid) REFERENCES Country(Cid)
);

CREATE TABLE District (
    Did INT PRIMARY KEY,
    Dname VARCHAR(50) NOT NULL,
    Sid INT,
    FOREIGN KEY (Sid) REFERENCES State(Sid)
);

CREATE TABLE City_info (
    Cid INT PRIMARY KEY,
    Cname VARCHAR(50) NOT NULL,
    Did INT,
    FOREIGN KEY (Did) REFERENCES District(Did)
);

CREATE TABLE Dept_info (
    Did INT PRIMARY KEY,
    Dname VARCHAR(50) NOT NULL
);

CREATE TABLE Emp_info (
    Eid INT PRIMARY KEY,
    Ename VARCHAR(50) NOT NULL,
    Did INT,
    Cid INT,
    Salary DECIMAL(10,2) CHECK (Salary >= 0),
    Experience INT CHECK (Experience >= 0),
    FOREIGN KEY (Did) REFERENCES Dept_info(Did),
    FOREIGN KEY (Cid) REFERENCES City_info(Cid)
);


-- Q2. Insert 5 records in each table
INSERT INTO Country VALUES 
(1, 'India'), (2, 'USA'), (3, 'UK'), (4, 'Canada'), (5, 'Japan');

INSERT INTO State VALUES 
(1, 'Gujarat', 1), (2, 'Maharashtra', 1), (3, 'California', 2), (4, 'Ontario', 4), (5, 'Tokyo', 5);

INSERT INTO District VALUES 
(1, 'Ahmedabad', 1), (2, 'Mumbai', 2), (3, 'Los Angeles', 3), (4, 'Toronto', 4), (5, 'Shinjuku', 5);

INSERT INTO City_info VALUES 
(1, 'Navrangpura', 1), (2, 'Andheri', 2), (3, 'Hollywood', 3), (4, 'Scarborough', 4), (5, 'Shibuya', 5);

INSERT INTO Dept_info VALUES 
(1, 'IT'), (2, 'HR'), (3, 'Finance'), (4, 'Marketing'), (5, 'Operations');

INSERT INTO Emp_info VALUES 
(1, 'Ravi', 1, 1, 40000, 3),
(2, 'Sneha', 2, 2, 50000, 5),
(3, 'John', 3, 3, 60000, 6),
(4, 'Amit', 4, 4, 45000, 2),
(5, 'Yuki', 5, 5, 70000, 7);

-- Q3. Display EmployeeName, DepartmentName, Salary, Experience, City, District, State, and Country
SELECT 
    e.Ename AS EmployeeName,
    d.Dname AS DepartmentName,
    e.Salary,
    e.Experience,
    c.Cname AS City,
    dis.Dname AS District,
    s.Sname AS State,
    co.Cname AS Country
FROM Emp_info e
JOIN Dept_info d ON e.Did = d.Did
JOIN City_info c ON e.Cid = c.Cid
JOIN District dis ON c.Did = dis.Did
JOIN State s ON dis.Sid = s.Sid
JOIN Country co ON s.Cid = co.Cid;