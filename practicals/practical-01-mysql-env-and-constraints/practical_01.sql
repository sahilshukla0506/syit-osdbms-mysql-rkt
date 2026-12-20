-- Practical 01: Introduction to MySQL Environment & Creating Tables with Constraints

CREATE DATABASE IF NOT EXISTS college_db;
USE college_db;

DROP TABLE IF EXISTS students;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(50) UNIQUE,
    course VARCHAR(20) DEFAULT 'Not Assigned',
    age INT CHECK (age >= 16)
);

SHOW TABLES;
DESC students;

-- Optional quick check of DEFAULT and CHECK behavior:
INSERT INTO students (student_id, name, email, age)
VALUES (1, 'Sahil', 'sahil@example.com', 19);

SELECT * FROM students;
