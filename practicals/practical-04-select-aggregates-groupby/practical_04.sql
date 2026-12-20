-- Practical 04: Simple SELECT Queries, Aggregate Functions & GROUP BY Analysis

CREATE DATABASE IF NOT EXISTS college_analytics;
USE college_analytics;

DROP TABLE IF EXISTS Students;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Marks INT,
    Department VARCHAR(10)
);

INSERT INTO Students VALUES
    (1, 'Ravi', 18, 78, 'IT'),
    (2, 'Sneha', 19, 85, 'CS'),
    (3, 'Amit', 18, 65, 'IT'),
    (4, 'Neha', 20, 92, 'CS'),
    (5, 'John', 19, 70, 'IT');

-- Part A: Simple SELECT queries
SELECT * FROM Students WHERE Department = 'IT';
SELECT Name, Marks FROM Students WHERE Marks > 75;
SELECT * FROM Students WHERE Age = 19;

-- Part B: Aggregate functions
SELECT COUNT(*) AS Total_Students FROM Students;
SELECT AVG(Marks) AS Average_Marks FROM Students;
SELECT MAX(Marks) AS Highest, MIN(Marks) AS Lowest FROM Students;

-- Part C: GROUP BY queries
SELECT Department, COUNT(*) AS Student_Count
FROM Students
GROUP BY Department;

SELECT Department, AVG(Marks) AS Avg_Marks
FROM Students
GROUP BY Department;

SELECT Department, SUM(Marks) AS Total_Marks
FROM Students
GROUP BY Department;

-- Bonus: HAVING filters grouped results
SELECT Department, AVG(Marks) AS Avg_Marks
FROM Students
GROUP BY Department
HAVING AVG(Marks) > 75;
