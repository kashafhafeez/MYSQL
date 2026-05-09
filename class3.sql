-- Create Database
CREATE DATABASE CompanyDB;

-- Use Database
USE CompanyDB;

-- Create Departments Table
CREATE TABLE Departments (
    DeptId INT PRIMARY KEY,
    DeptName VARCHAR(50)
);

-- Insert Values into Departments
INSERT INTO Departments VALUES (1, 'IT');
INSERT INTO Departments VALUES (2, 'HR');
INSERT INTO Departments VALUES (3, 'Finance');

-- Display Departments Data
SELECT * FROM Departments;

-- Create Employees Table with Foreign Key
CREATE TABLE Employees (
    EmpId INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Salary INT,
    DeptId INT,
    FOREIGN KEY (DeptId) REFERENCES Departments(DeptId)
);

-- Insert Values into Employees
INSERT INTO Employees VALUES (1, 'Ali', 50000, 1);
INSERT INTO Employees VALUES (2, 'Ahmed', 60000, 2);
INSERT INTO Employees VALUES (3, 'Sara', 70000, 1);
INSERT INTO Employees VALUES (4, 'Hamza', 55000, 3);

-- Display Employees Data
SELECT * FROM Employees;

-- Apply WHERE Condition
SELECT * FROM Employees
WHERE Salary > 55000;

-- AND Condition
SELECT * FROM Employees
WHERE Salary > 50000 AND DeptId = 1;

-- OR Condition
SELECT * FROM Employees
WHERE DeptId = 2 OR DeptId = 3;

-- LIKE Operator
SELECT * FROM Employees
WHERE EmpName LIKE 'A%';

-- BETWEEN Operator
SELECT * FROM Employees
WHERE Salary BETWEEN 50000 AND 65000;

-- IN Operator
SELECT * FROM Employees
WHERE DeptId IN (1, 3);

-- Order By Ascending
SELECT * FROM Employees
ORDER BY Salary ASC;

-- Order By Descending
SELECT * FROM Employees
ORDER BY Salary DESC;

-- Count Employees
SELECT COUNT(*) AS TotalEmployees
FROM Employees;

-- Average Salary
SELECT AVG(Salary) AS AverageSalary
FROM Employees;

-- Maximum Salary
SELECT MAX(Salary) AS HighestSalary
FROM Employees;

-- Minimum Salary
SELECT MIN(Salary) AS LowestSalary
FROM Employees;