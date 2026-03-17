# Library-Management-System
 Library Management System (SQL Project)
 Overview

This project is a Library Management System implemented using SQL.
It includes database creation, table design with relationships, and queries to retrieve meaningful information.

 Database: library
 Tables Created

Branch

Employee

Books

Customer

IssueStatus

ReturnStatus

 Table Structure
1. Branch

Branch_no (Primary Key)

Manager_Id

Branch_address

Contact_no

2. Employee

Emp_Id (Primary Key)

Emp_name

Position

Salary

Branch_no (Foreign Key → Branch.Branch_no)

3. Books

ISBN (Primary Key)

Book_title

Category

Rental_Price

Status (yes/no)

Author

Publisher

4. Customer

Customer_Id (Primary Key)

Customer_name

Customer_address

Reg_date

5. IssueStatus

Issue_Id (Primary Key)

Issued_cust (Foreign Key → Customer.Customer_Id)

Issued_book_name

Issue_date

Isbn_book (Foreign Key → Books.ISBN)

6. ReturnStatus

Return_Id (Primary Key)

Return_cust

Return_book_name

Return_date

Isbn_book2 (Foreign Key → Books.ISBN)

 SQL Queries (Questions & Solutions)
1. Retrieve the book title, category, and rental price of all available books.
SELECT Book_title, Category, Rental_Price
FROM Books
WHERE Status = 'yes';
2. List the employee names and their respective salaries in descending order of salary.
SELECT Emp_name, Salary
FROM Employee
ORDER BY Salary DESC;
3. Retrieve the book titles and the corresponding customers who have issued those books.
SELECT i.Issued_book_name, c.Customer_name
FROM IssueStatus i
JOIN Customer c ON i.Issued_cust = c.Customer_Id;
4. Display the total count of books in each category.
SELECT Category, COUNT(*) AS Total_Books
FROM Books
GROUP BY Category;
5. Retrieve the employee names and their positions for the employees whose salaries are above Rs.50,000.
SELECT Emp_name, Position
FROM Employee
WHERE Salary > 50000;
6. List the customer names who registered before 2022-01-01 and have not issued any books yet.
SELECT Customer_name
FROM Customer
WHERE Reg_date < '2022-01-01'
AND Customer_Id NOT IN (
    SELECT Issued_cust FROM IssueStatus
);
7. Display the branch numbers and the total count of employees in each branch.
SELECT Branch_no, COUNT(*) AS Total_Employees
FROM Employee
GROUP BY Branch_no;
8. Display the names of customers who have issued books in the month of June 2023.
SELECT DISTINCT c.Customer_name
FROM IssueStatus i
JOIN Customer c ON i.Issued_cust = c.Customer_Id
WHERE MONTH(i.Issue_date) = 6 AND YEAR(i.Issue_date) = 2023;
9. Retrieve book titles containing the word 'history'.
SELECT Book_title
FROM Books
WHERE Book_title LIKE '%history%';
10. Retrieve branch numbers along with employee count for branches having more than 5 employees.
SELECT Branch_no, COUNT(*) AS Total_Employees
FROM Employee
GROUP BY Branch_no
HAVING COUNT(*) > 5;
11. Retrieve the names of employees who manage branches and their respective branch addresses.
SELECT e.Emp_name, b.Branch_address
FROM Employee e
JOIN Branch b ON e.Emp_Id = b.Manager_Id;
12. Display the names of customers who have issued books with a rental price higher than Rs.25.
SELECT DISTINCT c.Customer_name
FROM IssueStatus i
JOIN Customer c ON i.Issued_cust = c.Customer_Id
JOIN Books b ON i.Isbn_book = b.ISBN
WHERE b.Rental_Price > 25;
How to Run

Create the database library

Execute table creation scripts

Insert sample data

Run the queries

Technologies Used

SQL (MySQL / MariaDB)

Author
shameem 
