-- Practical 10: Aggregate Functions with GROUP BY & HAVING + ANY, ALL, EXISTS

CREATE DATABASE IF NOT EXISTS company_sales;
USE company_sales;

DROP TABLE IF EXISTS Targets;
DROP TABLE IF EXISTS Sales;

CREATE TABLE Sales (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    amount INT,
    city VARCHAR(30)
);

CREATE TABLE Targets (
    emp_id INT PRIMARY KEY,
    target_amount INT
);

INSERT INTO Sales VALUES
    (1, 'Sahil', 5000, 'Mumbai'),
    (2, 'Aman',  7000, 'Pune'),
    (3, 'Neha',  4500, 'Mumbai'),
    (4, 'Tejas', 9000, 'Pune'),
    (5, 'Riya',  3000, 'Nashik');

INSERT INTO Targets VALUES
    (1, 4000),
    (2, 6500),
    (3, 6000),
    (4, 8000),
    (5, 3500);

-- Part A: GROUP BY & HAVING
SELECT city, SUM(amount) AS total_sales FROM Sales GROUP BY city;
SELECT city, COUNT(*) AS employee_count FROM Sales GROUP BY city;

SELECT city, AVG(amount) AS avg_sales
FROM Sales
GROUP BY city
HAVING AVG(amount) > 5000;

SELECT city, MAX(amount) AS highest, MIN(amount) AS lowest
FROM Sales
GROUP BY city;

-- Part B: ANY, ALL, EXISTS, NOT EXISTS
SELECT emp_name, amount
FROM Sales
WHERE amount > ANY (SELECT target_amount FROM Targets);

SELECT emp_name, amount
FROM Sales
WHERE amount > ALL (SELECT target_amount FROM Targets);

SELECT emp_name
FROM Sales s
WHERE EXISTS (
    SELECT 1 FROM Targets t WHERE t.emp_id = s.emp_id
);

SELECT emp_name
FROM Sales s
WHERE NOT EXISTS (
    SELECT 1 FROM Targets t WHERE t.emp_id = s.emp_id
);
