CREATE DATABASE library;
USE library;

CREATE TABLE Branch (
    Branch_no INT PRIMARY KEY,
    Manager_Id INT,
    Branch_address VARCHAR(100),
    Contact_no VARCHAR(15)
);
CREATE TABLE Employee (
    Emp_Id INT PRIMARY KEY,
    Emp_name VARCHAR(50),
    Position VARCHAR(50),
    Salary DECIMAL(10,2),
    Branch_no INT,
    FOREIGN KEY (Branch_no) REFERENCES Branch(Branch_no)
);
CREATE TABLE Books (
    ISBN VARCHAR(20) PRIMARY KEY,
    Book_title VARCHAR(100),
    Category VARCHAR(50),
    Rental_Price DECIMAL(10,2),
    Status VARCHAR(5),
    Author VARCHAR(50),
    Publisher VARCHAR(50)
);
CREATE TABLE Customer (
    Customer_Id INT PRIMARY KEY,
    Customer_name VARCHAR(50),
    Customer_address VARCHAR(100),
    Reg_date DATE
);
CREATE TABLE IssueStatus (
    Issue_Id INT PRIMARY KEY,
    Issued_cust INT,
    Issued_book_name VARCHAR(100),
    Issue_date DATE,
    Isbn_book VARCHAR(20),
    FOREIGN KEY (Issued_cust) REFERENCES Customer(Customer_Id),
    FOREIGN KEY (Isbn_book) REFERENCES Books(ISBN)
);
CREATE TABLE ReturnStatus (
    Return_Id INT PRIMARY KEY,
    Return_cust INT,
    Return_book_name VARCHAR(100),
    Return_date DATE,
    Isbn_book2 VARCHAR(20),
    FOREIGN KEY (Isbn_book2) REFERENCES Books(ISBN)
);

INSERT INTO Branch VALUES
(1, 101, 'MG Road, Kochi', '9876543210'),
(2, 102, 'Trivandrum Central', '9876543211'),
(3, 103, 'Calicut Main Branch', '9876543212'),
(4, 104, 'Thrissur Town', '9876543213');

INSERT INTO Employee VALUES
(101, 'Arun Kumar', 'Manager', 75000, 1),
(102, 'Meera Nair', 'Manager', 72000, 2),
(103, 'Rahul Das', 'Manager', 70000, 3),
(104, 'Anita Joseph', 'Manager', 68000, 4),
(105, 'Vishnu Raj', 'Clerk', 35000, 1),
(106, 'Neha Paul', 'Assistant', 40000, 1),
(107, 'Akhil S', 'Clerk', 30000, 2),
(108, 'Divya K', 'Assistant', 42000, 2),
(109, 'Manu P', 'Clerk', 32000, 3),
(110, 'Sneha M', 'Assistant', 38000, 3),
(111, 'Ravi T', 'Clerk', 31000, 3),
(112, 'Nithin B', 'Assistant', 39000, 3),
(113, 'Kiran V', 'Clerk', 33000, 3);

INSERT INTO Books VALUES
('ISBN001', 'World History', 'History', 30, 'yes', 'John Smith', 'Oxford'),
('ISBN002', 'Modern Physics', 'Science', 25, 'yes', 'Albert Newton', 'Pearson'),
('ISBN003', 'Indian History', 'History', 28, 'no', 'Ramesh Kumar', 'McGraw Hill'),
('ISBN004', 'Database Systems', 'Technology', 40, 'yes', 'Navathe', 'Pearson'),
('ISBN005', 'English Literature', 'Literature', 20, 'yes', 'William Blake', 'Penguin'),
('ISBN006', 'Computer Networks', 'Technology', 35, 'no', 'Andrew Tanenbaum', 'Pearson'),
('ISBN007', 'Ancient History', 'History', 32, 'yes', 'Peter Brown', 'Oxford');

INSERT INTO Customer VALUES
(1, 'Ajay Menon', 'Kochi', '2021-05-10'),
(2, 'Priya Nair', 'Trivandrum', '2023-03-12'),
(3, 'Suresh Babu', 'Calicut', '2020-11-20'),
(4, 'Anjali Das', 'Thrissur', '2022-07-15'),
(5, 'Rahul Pillai', 'Kollam', '2021-12-01'),
(6, 'Megha R', 'Kannur', '2023-02-14');

INSERT INTO IssueStatus VALUES
(1, 1, 'World History', '2023-06-10', 'ISBN001'),
(2, 2, 'Database Systems', '2023-06-15', 'ISBN004'),
(3, 4, 'English Literature', '2023-05-20', 'ISBN005'),
(4, 5, 'Ancient History', '2023-06-25', 'ISBN007');

INSERT INTO ReturnStatus VALUES
(1, 1, 'World History', '2023-06-20', 'ISBN001'),
(2, 4, 'English Literature', '2023-05-30', 'ISBN005');

SHOW TABLES;

SELECT Book_title, Category, Rental_Price
FROM Books
WHERE Status = 'yes';

SELECT Emp_name, Salary
FROM Employee
ORDER BY Salary DESC;

SELECT IssueStatus.Issued_book_name, Customer.Customer_name
FROM IssueStatus
JOIN Customer
ON IssueStatus.Issued_cust = Customer.Customer_Id;

SELECT Category, COUNT(*) AS Total_Books
FROM Books
GROUP BY Category;

SELECT Emp_name, Position
FROM Employee
WHERE Salary > 50000;

SELECT Customer_name
FROM Customer
WHERE Reg_date < '2022-01-01'
AND Customer_Id NOT IN
(SELECT Issued_cust FROM IssueStatus);

SELECT Branch_no, COUNT(*) AS Total_Employees
FROM Employee
GROUP BY Branch_no;

SELECT DISTINCT Customer.Customer_name
FROM IssueStatus
JOIN Customer
ON IssueStatus.Issued_cust = Customer.Customer_Id
WHERE MONTH(Issue_date) = 6
AND YEAR(Issue_date) = 2023;

SELECT Book_title
FROM Books
WHERE Book_title LIKE '%history%';

SELECT Branch_no, COUNT(*) AS Employee_Count
FROM Employee
GROUP BY Branch_no
HAVING COUNT(*) > 5;

SELECT Employee.Emp_name, Branch.Branch_address
FROM Employee
JOIN Branch
ON Employee.Emp_Id = Branch.Manager_Id;

SELECT DISTINCT Customer.Customer_name
FROM Customer
JOIN IssueStatus
ON Customer.Customer_Id = IssueStatus.Issued_cust
JOIN Books
ON IssueStatus.Isbn_book = Books.ISBN
WHERE Books.Rental_Price > 25;