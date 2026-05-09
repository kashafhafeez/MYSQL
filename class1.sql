-- Create Database
CREATE DATABASE SchoolDB;

-- Use Database
USE SchoolDB;

-- Create Students Table
CREATE TABLE Students (
    Id INT,
    Name VARCHAR(50),
    Age INT
);

-- Insert Values
INSERT INTO Students VALUES (1, 'Ali', 20);
INSERT INTO Students VALUES (2, 'Ahmed', 22);
INSERT INTO Students VALUES (3, 'Sara', 21);

-- Display All Data
SELECT * FROM Students;

-- Display Specific Column
SELECT Name FROM Students;

-- Apply Condition
SELECT * FROM Students
WHERE Age = 20;

-- Update Record
UPDATE Students
SET Age = 25
WHERE Id = 1;

-- Delete Record
DELETE FROM Students
WHERE Id = 2;

-- Create Employees Table
CREATE TABLE Employees (
    EmpId INT,
    EmpName VARCHAR(50),
    Salary INT
);

-- Insert Employee Values
INSERT INTO Employees VALUES (1, 'Hamza', 50000);
INSERT INTO Employees VALUES (2, 'Usman', 60000);

-- Display Employees Data
SELECT * FROM Employees;