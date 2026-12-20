-- Practical 08: Views (with CHECK OPTION), Transactions (COMMIT/ROLLBACK) & Privileges

CREATE DATABASE IF NOT EXISTS views_demo;
USE views_demo;

DROP VIEW IF EXISTS Gold_Members_Safe;
DROP VIEW IF EXISTS Gold_Members;
DROP TABLE IF EXISTS Membership;
DROP TABLE IF EXISTS employee;

CREATE TABLE Membership (
    member_name VARCHAR(40),
    membership_type VARCHAR(20),
    months_subscribed INT,
    monthly_fee INT
);

INSERT INTO Membership VALUES
    ('Rahul Mehta',  'Gold',     12, 1500),
    ('Priya Sharma', 'Silver',    6, 1200),
    ('Amit Kumar',   'Platinum', 18, 2000),
    ('Sneha Patil',  'Gold',      9, 1500),
    ('Vikas Singh',  'Silver',    4, 1200);

-- Step 1: Simple View
CREATE VIEW Gold_Members AS
SELECT member_name, months_subscribed, monthly_fee
FROM Membership
WHERE membership_type = 'Gold';

SELECT * FROM Gold_Members;

-- Step 2: View WITH CHECK OPTION
CREATE VIEW Gold_Members_Safe AS
SELECT member_name, membership_type, months_subscribed, monthly_fee
FROM Membership
WHERE membership_type = 'Gold'
WITH CHECK OPTION;

INSERT INTO Gold_Members_Safe (member_name, membership_type, months_subscribed, monthly_fee)
VALUES ('Karan Kapoor', 'Gold', 10, 1500);

-- Intentional error test (uncomment to observe CHECK OPTION failure):
-- INSERT INTO Gold_Members_Safe (member_name, membership_type, months_subscribed, monthly_fee)
-- VALUES ('Rohit Jain', 'Silver', 8, 1200);

-- Step 3 & 4: Replace View + calculated column
CREATE OR REPLACE VIEW Gold_Members AS
SELECT member_name, membership_type, months_subscribed, monthly_fee,
       (months_subscribed * monthly_fee) AS Total_Fee
FROM Membership
WHERE membership_type = 'Silver';

SELECT * FROM Gold_Members;

DROP VIEW Gold_Members_Safe;

-- Step 6–9: Transactions (COMMIT & ROLLBACK)
CREATE TABLE employee (
    srno INT,
    name VARCHAR(20)
);

SET autocommit = 0;
START TRANSACTION;
INSERT INTO employee VALUES (1, 'Smith'), (2, 'David');
SELECT * FROM employee;
ROLLBACK;
SELECT * FROM employee;  -- Empty set

START TRANSACTION;
INSERT INTO employee VALUES (1, 'Smith'), (2, 'David');
COMMIT;
SELECT * FROM employee;  -- Rows persisted

SET autocommit = 1;

-- Users & Privileges (run as root; replace lab password before any real use)
CREATE USER IF NOT EXISTS 'testuser'@'localhost' IDENTIFIED BY 'test123';
GRANT SELECT, INSERT ON views_demo.* TO 'testuser'@'localhost';
SHOW GRANTS FOR 'testuser'@'localhost';
REVOKE INSERT ON views_demo.* FROM 'testuser'@'localhost';
DROP USER 'testuser'@'localhost';
