-- ==========================================================
-- STEP 1: DATABASE & TABLES SETUP
-- ==========================================================

CREATE DATABASE IF NOT EXISTS College_Views_DB;
USE College_Views_DB;

-- Create Departments Table
CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(50) NOT NULL
);

-- Create Students Table
CREATE TABLE Students (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50) NOT NULL,
    City VARCHAR(50),
    Marks INT,
    Dept_ID INT,
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID)
);

-- ==========================================================
-- STEP 2: INSERT SAMPLE DATA
-- ==========================================================

INSERT INTO Departments (Dept_ID, Dept_Name) VALUES
(101, 'CSE'),
(102, 'ECE'),
(103, 'IT');

INSERT INTO Students (Student_ID, Student_Name, City, Marks, Dept_ID) VALUES
(1, 'Arun', 'Chennai', 85, 101),
(2, 'Bala', 'Madurai', 78, 102),
(3, 'Chitra', 'Coimbatore', 92, 101),
(4, 'Deepak', 'Chennai', 65, 103);

-- Verify base tables
SELECT * FROM Departments;
SELECT * FROM Students;

-- ==========================================================
-- STEP 3: VIEWS - PRACTICE QUESTIONS
-- ==========================================================

-- 1. Create a view named Student_View to display Student_ID, Student_Name and City.
CREATE VIEW Student_View AS
SELECT Student_ID, Student_Name, City
FROM Students;

-- 2. Display all records from Student_View.
SELECT * 
FROM Student_View;

-- 3. Create a view named Department_Student_View to display Student_Name and Dept_Name using Students and Departments tables.
CREATE VIEW Department_Student_View AS
SELECT s.Student_Name, d.Dept_Name
FROM Students s
JOIN Departments d ON s.Dept_ID = d.Dept_ID;

-- Verify Department_Student_View output
SELECT * 
FROM Department_Student_View;
