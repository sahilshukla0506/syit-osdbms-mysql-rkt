-- Practical 05: String, Mathematical & Date Functions in SQL

CREATE DATABASE IF NOT EXISTS functions_demo;
USE functions_demo;

DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(30),
    salary DECIMAL(10, 2),
    joining_date DATE
);

INSERT INTO employees VALUES
    (101, 'Sahil', 'Mumbai', 55000.00, '2022-04-01'),
    (102, 'Riya',  'Pune',   67000.00, '2021-06-15'),
    (103, 'Aman',  'Nashik', 45000.00, '2023-01-20'),
    (104, 'Tejas', 'Pune',   72000.00, '2019-12-01');

-- String functions
SELECT CONCAT(name, ' - ', city) AS emp_details FROM employees;
SELECT name, LENGTH(name) AS name_length FROM employees;
SELECT UPPER(name) AS upper_name, LOWER(name) AS lower_name FROM employees;
SELECT CONCAT('FY', 'BSc'), LEFT('Database', 4), RIGHT('Database', 4),
       MID('Relational', 3, 5), REPLACE('BScIT', 'IT', 'CS'),
       TRIM(' SQL '), REVERSE('SQL');

-- Mathematical functions
SELECT name, salary, ROUND(salary / 12, 2) AS monthly_salary FROM employees;
SELECT ABS(-10), CEIL(3.2), FLOOR(3.8), MOD(25, 4), POW(2, 3), SQRT(16), TRUNCATE(7.89, 1);

-- Date functions
SELECT name, joining_date,
       YEAR(joining_date) AS year_joined,
       MONTH(joining_date) AS month_joined,
       DATEDIFF(CURDATE(), joining_date) AS days_served,
       TIMESTAMPDIFF(YEAR, joining_date, CURDATE()) AS years_completed
FROM employees;

-- Combined functions
SELECT name, CONCAT(UPPER(city), ' - ', YEAR(joining_date)) AS details
FROM employees;
