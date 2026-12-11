-- ==========================================================
-- STEP 1: DATABASE & TABLES SETUP
-- ==========================================================

CREATE DATABASE IF NOT EXISTS College_Subqueries_DB;
USE College_Subqueries_DB;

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
(103, 'IT'),
(104, 'MECH'); -- Department with no students (to test Q5)

INSERT INTO Students (Student_ID, Student_Name, City, Marks, Dept_ID) VALUES
(1, 'Arun', 'Chennai', 85, 101),
(2, 'Bala', 'Madurai', 78, 102),
(3, 'Chitra', 'Coimbatore', 92, 101),
(4, 'Deepak', 'Chennai', 65, 103),
(5, 'Ezhil', 'Trichy', 88, 101);

-- Verify base tables
SELECT * FROM Departments;
SELECT * FROM Students;

-- ==========================================================
-- STEP 3: SUBQUERIES - PRACTICE QUESTIONS
-- ==========================================================

-- 1. Display the student details of students who scored more than the average marks of all students.
SELECT * 
FROM Students 
WHERE Marks > (SELECT AVG(Marks) FROM Students);

-- 2. Display the student details of the student who scored the highest marks.
SELECT * 
FROM Students 
WHERE Marks = (SELECT MAX(Marks) FROM Students);

-- 3. Display the names of students who belong to the CSE department.
SELECT Student_Name 
FROM Students 
WHERE Dept_ID IN (
    SELECT Dept_ID 
    FROM Departments 
    WHERE Dept_Name = 'CSE'
);

-- 4. Display the names of students who scored more than Bala.
SELECT Student_Name 
FROM Students 
WHERE Marks > (
    SELECT Marks 
    FROM Students 
    WHERE Student_Name = 'Bala'
);

-- 5. Display the departments that have at least one student.
SELECT * 
FROM Departments 
WHERE Dept_ID IN (
    SELECT DISTINCT Dept_ID 
    FROM Students
);
