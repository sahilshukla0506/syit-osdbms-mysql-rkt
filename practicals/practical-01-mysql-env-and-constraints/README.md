# Practical 01: Introduction to MySQL Environment & Creating Tables with Constraints

> **Source handout:** [`osdbms-practical-01.pdf`](osdbms-practical-01.pdf) · **SQL script:** [`practical_01.sql`](practical_01.sql)

## Aim
To understand the MySQL environment, create a database, create tables using proper data types and constraints (`PRIMARY KEY`, `NOT NULL`, `UNIQUE`, `DEFAULT`, `CHECK`), and inspect table structures.

## How to Run
```bash
mysql -u root -p < practical_01.sql
```

## Key Commands
| Command | Purpose |
| :--- | :--- |
| `CREATE DATABASE college_db;` | Creates a new database |
| `USE college_db;` | Selects the database |
| `CREATE TABLE students (...);` | Defines columns, data types & constraints |
| `SHOW TABLES;` | Lists tables in the selected database |
| `DESC students;` | Shows column types, NULL rules, keys & defaults |

## Expected Output (`DESC students;`)
```text
+------------+-------------+------+-----+--------------+-------+
| Field      | Type        | Null | Key | Default      | Extra |
+------------+-------------+------+-----+--------------+-------+
| student_id | int         | NO   | PRI | NULL         |       |
| name       | varchar(50) | NO   |     | NULL         |       |
| email      | varchar(50) | YES  | UNI | NULL         |       |
| course     | varchar(20) | YES  |     | Not Assigned |       |
| age        | int         | YES  |     | NULL         |       |
+------------+-------------+------+-----+--------------+-------+
```

## Common Mistakes & Real-Database Consequences
| Mistake | Real-Database Consequence |
| :--- | :--- |
| Forgetting `USE college_db;` | Fails with `No database selected` (or worse, creates tables inside the wrong database) |
| Omitting `PRIMARY KEY` | Allows duplicate rows, breaks foreign keys, and slows down queries dramatically |
| Missing semicolon `;` | CLI waits forever with `->` prompt until `;` is entered |
| Using `FLOAT` for money instead of `DECIMAL(M,D)` | Rounding errors corrupt financial/billing balances |
| Relying on `CHECK` in MySQL < 8.0.16 | Older MySQL versions parse `CHECK` without enforcing it (MySQL 8.0.16+ enforces it) |

## Practice & Viva Questions
1. Create a database `training_center` and a table `courses(course_id PK, cname NOT NULL, duration INT)`.
2. Add `phone VARCHAR(15)` to `students` and create a `faculty` table with `CHECK (salary > 20000)`.
3. **Viva:** Difference between `NOT NULL` and `UNIQUE`? Can a table have more than one `PRIMARY KEY`?
