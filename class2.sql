-- Create Database
CREATE DATABASE CollegeDB;

-- Use Database
USE CollegeDB;

-- Create Courses Table
CREATE TABLE Courses (
    CourseId INT PRIMARY KEY,
    CourseName VARCHAR(50),
    Fee INT
);

-- Insert Values into Courses
INSERT INTO Courses VALUES (1, 'Web Development', 25000);
INSERT INTO Courses VALUES (2, 'Graphic Designing', 20000);
INSERT INTO Courses VALUES (3, 'Database', 30000);

-- Display All Courses
SELECT * FROM Courses;

-- Create Teachers Table
CREATE TABLE Teachers (
    TeacherId INT PRIMARY KEY,
    TeacherName VARCHAR(50),
    SubjectName VARCHAR(50),
    Salary INT
);

-- Insert Values into Teachers
INSERT INTO Teachers VALUES (1, 'Ali', 'Database', 70000);
INSERT INTO Teachers VALUES (2, 'Ahmed', 'Programming', 80000);
INSERT INTO Teachers VALUES (3, 'Sara', 'Networking', 75000);

-- Display Teachers Data
SELECT * FROM Teachers;

-- Display Specific Columns
SELECT TeacherName, Salary FROM Teachers;

-- Apply WHERE Condition
SELECT * FROM Teachers
WHERE Salary > 75000;

-- Update Record
UPDATE Teachers
SET Salary = 90000
WHERE TeacherId = 2;

-- Delete Record
DELETE FROM Teachers
WHERE TeacherId = 3;

-- Order By Ascending choty sy bary value -- 20 -> 25 - 30
SELECT * FROM Courses
ORDER BY Fee ASC;

-- Order By Descending , bary sy choti value ->30 , ->25 ->20
SELECT * FROM Teachers
ORDER BY Salary DESC;

-- Count Total Teachers
SELECT COUNT(*) AS TotalTeachers
FROM Teachers;

-- Find Maximum Salary
SELECT MAX(Salary) AS HighestSalary
FROM Teachers;

-- Find Minimum Fee
SELECT MIN(Fee) AS LowestFee
FROM Courses;