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
