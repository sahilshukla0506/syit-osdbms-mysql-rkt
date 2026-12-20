# Practical 09: Database Security Operations — DCL & TCL

> **Source handout:** [`osdbms-practical-09.pdf`](osdbms-practical-09.pdf) · **SQL script:** [`practical_09.sql`](practical_09.sql)

## Aim
To implement **DCL** (`CREATE USER`, `GRANT`, `REVOKE`, `SHOW GRANTS`) for role-based access control and **TCL** (`START TRANSACTION`, `COMMIT`, `ROLLBACK`, `SAVEPOINT`, `ROLLBACK TO`) for safe updates.

## How to Run
```bash
mysql -u root -p < practical_09.sql
```

*(Note: In MySQL 8.0, running `REVOKE DELETE` without granting `DELETE` first raises Error 1141 — `practical_09.sql` grants `DELETE` before revoking it so the script executes cleanly.)*

## Common Mistakes & Real-Database Consequences
| Mistake | Real-Database Consequence |
| :--- | :--- |
| Using the `root` account inside web/mobile applications | One SQL injection bug exposes **all databases on the entire server** (use least-privilege users!) |
| Granting `ON *.*` instead of `ON college.student` | User gains access to sensitive system tables and other apps' databases |
| Running `REVOKE` on a privilege that was never granted | Fails with `ERROR 1141: There is no such grant defined for user` |
| Using `ROLLBACK TO sp1` without a final `COMMIT` | Even the changes *before* `sp1` stay uncommitted and vanish when the session closes |
| Using weak passwords like `'clerk123'` or `'root'` | Trivial brute-force breach if MySQL port `3306` is exposed |

## Practice & Viva Questions
1. Create a read-only user (`SELECT` only) and test inserting a row as that user.
2. Perform multiple updates and undo only the last update with `SAVEPOINT`.
3. **Viva:** Difference between `GRANT` and `REVOKE`? Give a real-life example of TCL (e.g., bank transfer).
