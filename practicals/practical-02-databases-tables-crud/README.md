# Practical 02: Databases, Tables, Constraints & Basic CRUD Operations

> **Source handout:** [`osdbms-practical-02.pdf`](osdbms-practical-02.pdf) · **SQL script:** [`practical_02.sql`](practical_02.sql)

## Aim
To create databases and tables (`BOOK`, `ORDERS`, `STUDENT`) with proper MySQL data types and constraints, and perform `INSERT`, `SELECT`, `UPDATE`, and `DELETE` (CRUD) operations.

## How to Run
```bash
mysql -u root -p < practical_02.sql
```

## Fixes Applied in `practical_02.sql`
- **Foreign Key syntax:** MySQL silently ignores inline `BOOKID VARCHAR(10) REFERENCES BOOK(BOOKID)` — changed to table-level `FOREIGN KEY (BOOKID) REFERENCES BOOK(BOOKID)`.
- **Partial `INSERT` rows:** Rows 4 and 5 in the handout omitted `COURSE` without a column list — split into a separate `INSERT INTO STUDENT (SRNO, SNAME, GRADE, REMARK)` so MySQL inserts `NULL` cleanly.

## Common Mistakes & Real-Database Consequences
| Mistake | Real-Database Consequence |
| :--- | :--- |
| **Running `DELETE FROM STUDENT;` or `UPDATE` without `WHERE`** | **Wipes or overwrites every single row in the table instantly** |
| Using inline `REFERENCES` in MySQL `CREATE TABLE` | Foreign key is **silently ignored** — orphan/invalid IDs get inserted unchecked |
| Inserting partial columns without naming the columns | Fails with `Column count doesn't match value count` |
| Confusing `CHAR(n)` and `VARCHAR(n)` | `CHAR` wastes storage padding short strings with spaces |

## Practice & Viva Questions
1. Add `CITY VARCHAR(20)` to `STUDENT` and update all `NULL` `COURSE` values to `'PYTHON'`.
2. Rename `STUDENT` to `STUDENT_INFO` and verify with `SHOW TABLES;`.
3. **Viva:** What happens if a `DELETE` statement has no `WHERE` clause? Difference between `CHAR` and `VARCHAR`?
