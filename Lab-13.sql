--From the above given table perform the following queries:
--Part � A:
--1. List all books with their authors.

SELECT
Book.Title,Author.AuthorName
FROM Author JOIN Book
ON Book.AuthorID=Author.AuthorID

SELECT * FROM Publisher

--2. List all books with their publishers.

SELECT
Book.Title,Publisher.PublisherName
FROM Publisher JOIN Book
ON Book.PublisherID=Publisher.PublisherID


--3. List all books with their authors and publishers.

SELECT
Book.Title,Publisher.PublisherName,Author.AuthorName
FROM Publisher JOIN Book 
ON Book.PublisherID=Publisher.PublisherID
JOIN Author
ON Book.AuthorID=Author.AuthorID


--4. List all books published after 2010 with their authors and publisher and price.

SELECT
Book.Title,Publisher.PublisherName,Author.AuthorName,Book.Price
FROM Publisher JOIN Book 
ON Book.PublisherID=Publisher.PublisherID
JOIN Author
ON Book.AuthorID=Author.AuthorID
WHERE Book.PublicationYear>2010

--5. List all authors and the number of books they have written. 

SELECT
Author.AuthorName,COUNT(Book.AuthorID)
FROM Author LEFT JOIN Book
ON Book.AuthorID=Author.AuthorID
GROUP BY Author.AuthorName


--6. List all publishers and the total price of books they have published.

SELECT
Publisher.PublisherName,SUM(Book.Price)
FROM Publisher JOIN Book
ON Book.PublisherID=Publisher.PublisherID
GROUP BY Publisher.PublisherName

--7. List authors who have not written any books.

SELECT
Author.AuthorName,COUNT(Book.AuthorID)
FROM Author LEFT JOIN Book
ON Book.AuthorID=Author.AuthorID
GROUP BY Author.AuthorName
HAVING COUNT(Book.AuthorID)=0

--8. Display total number of Books and Average Price of every Author.

SELECT
Author.AuthorName,AVG(Book.Price),COUNT(Author.AuthorID)
FROM Author LEFT JOIN Book
ON Book.AuthorID=Author.AuthorID
GROUP BY Author.AuthorName

--9. lists each publisher along with the total number of books they have published, sorted from highest to
--lowest.

SELECT
Publisher.PublisherName,COUNT(Book.PublisherID)
FROM Publisher LEFT JOIN Book
ON Book.PublisherID=Publisher.PublisherID
GROUP BY Publisher.PublisherName
ORDER BY COUNT(Book.PublisherID) DESC

--10. Display number of books published each year.

SELECT PublicationYear,COUNT(PublicationYear)
FROM BOOK
GROUP BY PublicationYear

--Part � B:
--1. List the publishers whose total book prices exceed 500, ordered by the total price.

SELECT
Publisher.PublisherName,SUM(Book.Price)
FROM Publisher LEFT JOIN Book
ON Book.PublisherID=Publisher.PublisherID
GROUP BY Publisher.PublisherName
HAVING SUM(Book.Price)>500
ORDER BY SUM(Book.Price) DESC

--2. List most expensive book for each author, sort it with the highest price.
SELECT Author.AuthorName,MAX(Book.Price)
FROM Author LEFT JOIN BOOK 
ON BOOK.AuthorID=Author.AuthorID
GROUP BY Author.AuthorName
ORDER BY MAX(Book.Price) DESC


--Part � C: Create table as per following schema with proper validation and try to insert data which violate your
--validation.
--1. Emp_info(Eid, Ename, Did, Cid, Salary, Experience)
--Dept_info(Did, Dname)
--City_info(Cid, Cname, Did))
--District(Did, Dname, Sid)
--State(Sid, Sname, Cid)
--Country(Cid, Cname)
--2. Insert 5 records in each table.
--3. Display employeename, departmentname, Salary, Experience, City, District, State and country of all
--employees.
