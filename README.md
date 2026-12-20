# Open Source Database: MySQL — SYIT Sem IV (RKT College)

Complete syllabus, beginner notes, practice sheets, and **Practicals 1–10** (March 2026 edition, each with runnable **`.sql`** scripts and its own **`README.md`**) for **S.Y. B.Sc. Information Technology (Semester IV — Minor)** under **NEP** at **R. K. Talreja College**.

---

## Syllabus & Index

| Document | Description | Link |
| :--- | :--- | :--- |
| Sem IV Syllabus | Official Open Source Database: MySQL (Theory + Practical) | [osdbms-mysql-sem4-syllabus.pdf](syllabus/osdbms-mysql-sem4-syllabus.pdf) |
| Practical Index | RKT College SYBSc IT 2025–26 index | [mysql-practical-index.pdf](syllabus/mysql-practical-index.pdf) |

---

## Notes & Practice Sheets

| Material | Link |
| :--- | :--- |
| Chapter 4 — Creating & Managing Databases (story-based notes) | [chapter-4-creating-and-managing-databases.docx](notes/chapter-4-creating-and-managing-databases.docx) |
| MySQL Functions Practice Sheet | [mysql-functions-practice.pdf](practice/mysql-functions-practice.pdf) |
| SQL Practice Sample Sheet | [sql-practice-sample.pdf](practice/sql-practice-sample.pdf) |

---

## Practicals 1–10 (PDF + Runnable `.sql` + Individual `README.md`)

| # | Practical | Key Commands / Topics | SQL File |
| :---: | :--- | :--- | :--- |
| 1 | [MySQL Environment & Creating Tables with Constraints](practicals/practical-01-mysql-env-and-constraints/) | `CREATE DATABASE`, `CREATE TABLE`, `PK`, `NOT NULL`, `UNIQUE`, `DEFAULT`, `CHECK`, `DESC` | [`practical_01.sql`](practicals/practical-01-mysql-env-and-constraints/practical_01.sql) |
| 2 | [Databases, Tables, Constraints & Basic CRUD](practicals/practical-02-databases-tables-crud/) | `BOOK`/`ORDERS`/`STUDENT`, `FOREIGN KEY`, `INSERT`, `UPDATE`, `DELETE` | [`practical_02.sql`](practicals/practical-02-databases-tables-crud/practical_02.sql) |
| 3 | [Table Management & Backup / Restore](practicals/practical-03-table-mgmt-and-backup/) | `ALTER`, `RENAME`, `DROP`, `TRUNCATE`, `mysqldump` | [`practical_03.sql`](practicals/practical-03-table-mgmt-and-backup/practical_03.sql) |
| 4 | [Simple SELECT, Aggregate Functions & GROUP BY](practicals/practical-04-select-aggregates-groupby/) | `WHERE`, `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `GROUP BY`, `HAVING` | [`practical_04.sql`](practicals/practical-04-select-aggregates-groupby/practical_04.sql) |
| 5 | [String, Mathematical & Date Functions](practicals/practical-05-string-math-date-functions/) | `CONCAT`, `LENGTH`, `UPPER`, `REPLACE`, `ROUND`, `MOD`, `DATEDIFF`, `NOW` | [`practical_05.sql`](practicals/practical-05-string-math-date-functions/practical_05.sql) |
| 6 | [JOINs & UNION](practicals/practical-06-joins-and-union/) | `INNER`, `LEFT`, `RIGHT`, `FULL OUTER` (via `UNION`), `CROSS JOIN`, `UNION` | [`practical_06.sql`](practicals/practical-06-joins-and-union/practical_06.sql) |
| 7 | [Subqueries Using IN, EXISTS & NOT EXISTS](practicals/practical-07-subqueries-in-exists/) | Non-correlated & correlated subqueries | [`practical_07.sql`](practicals/practical-07-subqueries-in-exists/practical_07.sql) |
| 8 | [Views, Transactions & User Privileges](practicals/practical-08-views-transactions-privileges/) | `VIEW`, `WITH CHECK OPTION`, `COMMIT`, `ROLLBACK`, `GRANT`, `REVOKE` | [`practical_08.sql`](practicals/practical-08-views-transactions-privileges/practical_08.sql) |
| 9 | [Database Security — DCL & TCL](practicals/practical-09-dcl-and-tcl-security/) | `CREATE USER`, `GRANT`, `REVOKE`, `SHOW GRANTS`, `SAVEPOINT`, `ROLLBACK TO` | [`practical_09.sql`](practicals/practical-09-dcl-and-tcl-security/practical_09.sql) |
| 10 | [GROUP BY / HAVING & ANY, ALL, EXISTS](practicals/practical-10-groupby-having-any-all-exists/) | Sales/Targets analytics, `ANY`, `ALL`, `EXISTS`, `NOT EXISTS` | [`practical_10.sql`](practicals/practical-10-groupby-having-any-all-exists/practical_10.sql) |

---

## How to Run the SQL Scripts
- **MySQL Command Line:**
  ```bash
  mysql -u root -p < practicals/practical-01-mysql-env-and-constraints/practical_01.sql
  ```
- **MySQL Workbench:** Open any `.sql` file (`File → Open SQL Script`) and execute with the lightning-bolt icon.

## Quick Database Safety Tips
- Never run `UPDATE` or `DELETE` without checking the `WHERE` clause first (use `SELECT` with the same `WHERE` to preview affected rows).
- Never use `DROP TABLE` or `TRUNCATE TABLE` on live data without a verified `mysqldump` backup.
- Never commit real database passwords to GitHub — the sample passwords in Practicals 8 & 9 are strictly for local lab exercises.
