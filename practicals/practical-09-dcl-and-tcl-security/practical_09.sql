-- Practical 09: Database Security Operations — DCL (GRANT/REVOKE) & TCL (COMMIT/ROLLBACK/SAVEPOINT)
-- Run as root / admin user in your local lab.

CREATE DATABASE IF NOT EXISTS college;
USE college;

DROP TABLE IF EXISTS student;

CREATE TABLE student (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    course VARCHAR(30),
    fees_paid INT
);

INSERT INTO student VALUES
    (1, 'Rohit', 'BSc IT', 30000),
    (2, 'Sneha', 'BSc CS', 28000),
    (3, 'Amit',  'BSc IT', 30000);

SELECT * FROM student;

-- Part C: DCL (Create restricted user, grant & revoke privileges)
DROP USER IF EXISTS 'clerk'@'localhost';
CREATE USER 'clerk'@'localhost' IDENTIFIED BY 'clerk123';

GRANT SELECT ON college.student TO 'clerk'@'localhost';
GRANT INSERT ON college.student TO 'clerk'@'localhost';
GRANT DELETE ON college.student TO 'clerk'@'localhost';
-- Note: MySQL throws Error 1141 if you REVOKE a privilege that was never granted,
-- so DELETE is granted above solely to demonstrate revoking it below.
REVOKE DELETE ON college.student FROM 'clerk'@'localhost';

SHOW GRANTS FOR 'clerk'@'localhost';

-- Part D: TCL (COMMIT, ROLLBACK, SAVEPOINT)
START TRANSACTION;
UPDATE student SET fees_paid = 32000 WHERE student_id = 1;
SELECT * FROM student;
COMMIT;

-- Rollback wrong update
START TRANSACTION;
UPDATE student SET fees_paid = 50000 WHERE student_id = 2;
SELECT * FROM student;
ROLLBACK;
SELECT * FROM student;

-- Partial rollback with SAVEPOINT
START TRANSACTION;
UPDATE student SET fees_paid = 31000 WHERE student_id = 3;
SAVEPOINT sp1;
UPDATE student SET fees_paid = 45000 WHERE student_id = 3;
ROLLBACK TO sp1;
COMMIT;

SELECT * FROM student;

-- Clean up demo account
DROP USER 'clerk'@'localhost';
