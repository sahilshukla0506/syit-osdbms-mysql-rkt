-- Practical 07: Subqueries Using IN, EXISTS & NOT EXISTS

CREATE DATABASE IF NOT EXISTS subqueries_demo;
USE subqueries_demo;

DROP TABLE IF EXISTS Results;
DROP TABLE IF EXISTS Students;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(30),
    dept VARCHAR(10)
);

CREATE TABLE Results (
    student_id INT,
    subject VARCHAR(20),
    marks INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

INSERT INTO Students VALUES
    (1, 'Aditi', 'CS'),
    (2, 'Rahul', 'IT'),
    (3, 'Priya', 'CS'),
    (4, 'Karan', 'ECE'),
    (5, 'Meera', 'CS');

INSERT INTO Results VALUES
    (1, 'DBMS', 85),
    (3, 'DBMS', 90),
    (4, 'DBMS', 78),
    (1, 'Java', 88),
    (2, 'DBMS', 45),
    (3, 'Java', 92);

-- Step 1: IN clause (students who appeared for DBMS)
SELECT name
FROM Students
WHERE student_id IN (
    SELECT student_id FROM Results WHERE subject = 'DBMS'
);

-- Step 2: EXISTS clause (correlated)
SELECT name
FROM Students s
WHERE EXISTS (
    SELECT 1 FROM Results r
    WHERE r.student_id = s.student_id AND r.subject = 'DBMS'
);

-- Step 3: NOT EXISTS clause (students with no exam records -> Meera)
SELECT name
FROM Students s
WHERE NOT EXISTS (
    SELECT 1 FROM Results r WHERE r.student_id = s.student_id
);

-- Step 4: Departments having students with marks > 80
SELECT DISTINCT dept
FROM Students s
WHERE EXISTS (
    SELECT 1 FROM Results r
    WHERE r.student_id = s.student_id AND r.marks > 80
);

-- Step 5: Subjects attempted by CS students
SELECT DISTINCT subject
FROM Results
WHERE student_id IN (
    SELECT student_id FROM Students WHERE dept = 'CS'
);

-- Step 6: Students scoring less than 50
SELECT DISTINCT s.name
FROM Students s
WHERE s.student_id IN (
    SELECT student_id FROM Results WHERE marks < 50
);
