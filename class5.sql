-- =========================================
-- CREATE DATABASE
-- =========================================

CREATE DATABASE LibraryDB;

-- Select Database
USE LibraryDB;

-- =========================================
-- CREATE AUTHORS TABLE
-- =========================================

CREATE TABLE Authors (
    AuthorId INT PRIMARY KEY,
    AuthorName VARCHAR(50),
    Country VARCHAR(50)
);

-- =========================================
-- INSERT VALUES INTO AUTHORS
-- =========================================

INSERT INTO Authors VALUES (1, 'John', 'USA');
INSERT INTO Authors VALUES (2, 'Ahmed', 'Pakistan');
INSERT INTO Authors VALUES (3, 'David', 'UK');

-- =========================================
-- DISPLAY AUTHORS TABLE
-- =========================================

SELECT * FROM Authors;

-- OUTPUT:
-- +----------+------------+-----------+
-- | AuthorId | AuthorName | Country   |
-- +----------+------------+-----------+
-- | 1        | John       | USA       |
-- | 2        | Ahmed      | Pakistan  |
-- | 3        | David      | UK        |
-- +----------+------------+-----------+

-- =========================================
-- CREATE BOOKS TABLE
-- =========================================

CREATE TABLE Books (
    BookId INT PRIMARY KEY,
    BookName VARCHAR(100),
    Price INT,
    AuthorId INT,
    FOREIGN KEY (AuthorId) REFERENCES Authors(AuthorId)
);

-- =========================================
-- INSERT VALUES INTO BOOKS
-- =========================================

INSERT INTO Books VALUES (101, 'SQL Basics', 1500, 1);
INSERT INTO Books VALUES (102, 'Web Development', 2000, 2);
INSERT INTO Books VALUES (103, 'Python Guide', 2500, 3);

-- =========================================
-- DISPLAY BOOKS TABLE
-- =========================================

SELECT * FROM Books;

-- OUTPUT:
-- +--------+------------------+-------+----------+
-- | BookId | BookName         | Price | AuthorId |
-- +--------+------------------+-------+----------+
-- | 101    | SQL Basics       | 1500  | 1        |
-- | 102    | Web Development  | 2000  | 2        |
-- | 103    | Python Guide     | 2500  | 3        |
-- +--------+------------------+-------+----------+

-- =========================================
-- DISTINCT KEYWORD
-- Shows unique values only
-- =========================================

SELECT DISTINCT Country
FROM Authors;

-- OUTPUT:
-- USA
-- Pakistan
-- UK

-- =========================================
-- ALIAS NAME
-- Change column display name
-- =========================================

SELECT BookName AS Book_Title
FROM Books;

-- OUTPUT:
-- +------------------+
-- | Book_Title       |
-- +------------------+
-- | SQL Basics       |
-- | Web Development  |
-- | Python Guide     |
-- +------------------+

-- =========================================
-- ADD NEW COLUMN
-- =========================================

ALTER TABLE Books
ADD PublishYear INT;

-- =========================================
-- UPDATE COLUMN VALUE
-- =========================================

UPDATE Books
SET PublishYear = 2025
WHERE BookId = 101;

-- =========================================
-- DISPLAY UPDATED TABLE
-- =========================================

SELECT * FROM Books;

-- OUTPUT:
-- +--------+------------------+-------+----------+-------------+
-- | BookId | BookName         | Price | AuthorId | PublishYear |
-- +--------+------------------+-------+----------+-------------+
-- | 101    | SQL Basics       | 1500  | 1        | 2025        |
-- | 102    | Web Development  | 2000  | 2        | NULL        |
-- | 103    | Python Guide     | 2500  | 3        | NULL        |
-- +--------+------------------+-------+----------+-------------+

-- =========================================
-- RENAME TABLE
-- =========================================

RENAME TABLE Authors TO Writers;

-- =========================================
-- DISPLAY WRITERS TABLE
-- =========================================

SELECT * FROM Writers;

-- =========================================
-- LIMIT COMMAND
-- Shows limited records
-- =========================================

SELECT * FROM Books
LIMIT 2;

-- OUTPUT:
-- Only first 2 rows will display

-- =========================================
-- CREATE BACKUP TABLE
-- =========================================

CREATE TABLE BooksBackup
AS
SELECT * FROM Books;

-- =========================================
-- DISPLAY BACKUP TABLE
-- =========================================

SELECT * FROM BooksBackup;

-- =========================================
-- DROP COLUMN
-- Remove a column from table
-- =========================================

ALTER TABLE Books
DROP COLUMN PublishYear;

-- =========================================
-- DISPLAY BOOKS TABLE AFTER DROP
-- =========================================

SELECT * FROM Books;

-- OUTPUT:
-- PublishYear column removed

-- =========================================
-- TRUNCATE TABLE
-- Remove all data only
-- =========================================

TRUNCATE TABLE BooksBackup;

-- =========================================
-- DISPLAY EMPTY BACKUP TABLE
-- =========================================

SELECT * FROM BooksBackup;

-- OUTPUT:
-- Empty table