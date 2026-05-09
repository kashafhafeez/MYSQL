-- Create Database
CREATE DATABASE LibraryDB;

-- Use Database
USE LibraryDB;

-- Create Authors Table
CREATE TABLE Authors (
    AuthorId INT PRIMARY KEY,
    AuthorName VARCHAR(50),
    Country VARCHAR(50)
);

-- Insert Values into Authors
INSERT INTO Authors VALUES (1, 'John', 'USA');
INSERT INTO Authors VALUES (2, 'Ahmed', 'Pakistan');
INSERT INTO Authors VALUES (3, 'David', 'UK');

-- Create Books Table
CREATE TABLE Books (
    BookId INT PRIMARY KEY,
    BookName VARCHAR(100),
    Price INT,
    AuthorId INT,
    FOREIGN KEY (AuthorId) REFERENCES Authors(AuthorId)
);

-- Insert Values into Books
INSERT INTO Books VALUES (101, 'SQL Basics', 1500, 1);
INSERT INTO Books VALUES (102, 'Web Development', 2000, 2);
INSERT INTO Books VALUES (103, 'Python Guide', 2500, 3);

-- Display Books Data
SELECT * FROM Books;

-- DISTINCT Keyword
SELECT DISTINCT Country
FROM Authors;

-- Alias Name
SELECT BookName AS Book_Title
FROM Books;

-- Add New Column
ALTER TABLE Books
ADD PublishYear INT;

-- Update Publish Year
UPDATE Books
SET PublishYear = 2025
WHERE BookId = 101;

-- Rename Table
RENAME TABLE Authors TO Writers;

-- Display Writers Table
SELECT * FROM Writers;

-- Limit Records
SELECT * FROM Books
LIMIT 2;

-- Create Backup Table
CREATE TABLE BooksBackup
AS
SELECT * FROM Books;

-- Drop Column
ALTER TABLE Books
DROP COLUMN PublishYear;

-- Truncate Table
TRUNCATE TABLE BooksBackup;