-- ============================================================
-- SQL Project: Student Database Management System
-- Author: Srira
-- Description: Demonstrates SQL skills using a Student DB
-- ============================================================

-- -------------------------
-- 1. CREATE DATABASE
-- -------------------------
CREATE DATABASE IF NOT EXISTS StudentDB;
USE StudentDB;

-- -------------------------
-- 2. CREATE TABLES
-- -------------------------

CREATE TABLE Students (
    StudentID   INT PRIMARY KEY AUTO_INCREMENT,
    FirstName   VARCHAR(50) NOT NULL,
    LastName    VARCHAR(50) NOT NULL,
    Email       VARCHAR(100) UNIQUE NOT NULL,
    Age         INT CHECK (Age >= 18),
    EnrollDate  DATE DEFAULT (CURRENT_DATE)
);

CREATE TABLE Courses (
    CourseID    INT PRIMARY KEY AUTO_INCREMENT,
    CourseName  VARCHAR(100) NOT NULL,
    Credits     INT NOT NULL,
    Department  VARCHAR(50)
);

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID    INT,
    CourseID     INT,
    Grade        CHAR(2),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID)  REFERENCES Courses(CourseID)
);

-- -------------------------
-- 3. INSERT SAMPLE DATA
-- -------------------------

INSERT INTO Students (FirstName, LastName, Email, Age, EnrollDate) VALUES
('Srira',   'Reddy',   'srira@example.com',   21, '2024-06-01'),
('Arjun',   'Kumar',   'arjun@example.com',   22, '2024-06-01'),
('Priya',   'Sharma',  'priya@example.com',   20, '2024-07-15'),
('Neha',    'Verma',   'neha@example.com',    23, '2024-07-15'),
('Rahul',   'Singh',   'rahul@example.com',   21, '2024-08-01');

INSERT INTO Courses (CourseName, Credits, Department) VALUES
('Database Management',     4, 'Computer Science'),
('Data Structures',         3, 'Computer Science'),
('Web Development',         3, 'Information Technology'),
('Machine Learning',        4, 'Artificial Intelligence'),
('Operating Systems',       3, 'Computer Science');

INSERT INTO Enrollments (StudentID, CourseID, Grade) VALUES
(1, 1, 'A'),
(1, 2, 'B+'),
(1, 3, 'A'),
(2, 1, 'B'),
(2, 4, 'A+'),
(3, 2, 'A'),
(3, 3, 'B+'),
(4, 4, 'A'),
(4, 5, 'B'),
(5, 1, 'C+'),
(5, 5, 'B+');

-- -------------------------
-- 4. SELECT QUERIES
-- -------------------------

-- List all students
SELECT * FROM Students;

-- List all courses with department
SELECT CourseName, Credits, Department FROM Courses ORDER BY Credits DESC;

-- Students enrolled in 'Database Management'
SELECT s.FirstName, s.LastName, e.Grade
FROM Students s
INNER JOIN Enrollments e ON s.StudentID = e.StudentID
INNER JOIN Courses c     ON e.CourseID  = c.CourseID
WHERE c.CourseName = 'Database Management';

-- -------------------------
-- 5. AGGREGATE FUNCTIONS
-- -------------------------

-- Total number of students
SELECT COUNT(*) AS TotalStudents FROM Students;

-- Average age of students
SELECT AVG(Age) AS AverageAge FROM Students;

-- Number of enrollments per course
SELECT c.CourseName, COUNT(e.EnrollmentID) AS TotalEnrolled
FROM Courses c
LEFT JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY c.CourseName
ORDER BY TotalEnrolled DESC;

-- -------------------------
-- 6. FILTERING WITH WHERE & HAVING
-- -------------------------

-- Students older than 21
SELECT FirstName, LastName, Age FROM Students WHERE Age > 21;

-- Courses with more than 1 enrollment
SELECT c.CourseName, COUNT(*) AS Enrolled
FROM Enrollments e
JOIN Courses c ON e.CourseID = c.CourseID
GROUP BY c.CourseName
HAVING COUNT(*) > 1;

-- -------------------------
-- 7. UPDATE & DELETE
-- -------------------------

-- Update a student's grade
UPDATE Enrollments SET Grade = 'A+' WHERE StudentID = 1 AND CourseID = 2;

-- Delete a student record (safe delete)
DELETE FROM Enrollments WHERE StudentID = 5;
DELETE FROM Students WHERE StudentID = 5;

-- -------------------------
-- 8. VIEW
-- -------------------------

CREATE VIEW StudentCourseView AS
SELECT s.FirstName, s.LastName, c.CourseName, e.Grade
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c     ON e.CourseID  = c.CourseID;

-- Query the view
SELECT * FROM StudentCourseView ORDER BY LastName;

-- -------------------------
-- 9. SUBQUERY
-- -------------------------

-- Students who scored 'A' in any course
SELECT FirstName, LastName FROM Students
WHERE StudentID IN (
    SELECT StudentID FROM Enrollments WHERE Grade = 'A'
);
