-- Practical 06: JOINs (INNER, LEFT, RIGHT, FULL OUTER via UNION, CROSS) & UNION

CREATE DATABASE IF NOT EXISTS joins_demo;
USE joins_demo;

DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Departments;

CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(30)
);

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    Name VARCHAR(30),
    DeptID INT NULL
);

INSERT INTO Departments VALUES
    (101, 'HR'),
    (102, 'IT'),
    (103, 'Marketing');

INSERT INTO Employees VALUES
    (1, 'Alice', 101),
    (2, 'Bob',   102),
    (3, 'Charlie', NULL);

-- Step 1: INNER JOIN
SELECT e.Name, d.DeptName
FROM Employees e
INNER JOIN Departments d ON e.DeptID = d.DeptID;

-- Step 2: LEFT OUTER JOIN
SELECT e.Name, d.DeptName
FROM Employees e
LEFT JOIN Departments d ON e.DeptID = d.DeptID;

-- Step 3: RIGHT OUTER JOIN
SELECT e.Name, d.DeptName
FROM Employees e
RIGHT JOIN Departments d ON e.DeptID = d.DeptID;

-- Step 4: FULL OUTER JOIN (MySQL workaround using UNION)
SELECT e.Name, d.DeptName
FROM Employees e
LEFT JOIN Departments d ON e.DeptID = d.DeptID
UNION
SELECT e.Name, d.DeptName
FROM Employees e
RIGHT JOIN Departments d ON e.DeptID = d.DeptID;

-- Step 5: CROSS JOIN (Cartesian product)
SELECT e.Name, d.DeptName
FROM Employees e
CROSS JOIN Departments d;

-- Step 6: UNION (unique department IDs from both tables)
SELECT DeptID FROM Employees
UNION
SELECT DeptID FROM Departments;
