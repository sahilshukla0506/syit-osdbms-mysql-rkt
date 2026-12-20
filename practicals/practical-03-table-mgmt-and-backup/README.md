# Practical 03: Table Management & Backup / Restore Operations

> **Source handout:** [`osdbms-practical-03.pdf`](osdbms-practical-03.pdf) · **SQL script:** [`practical_03.sql`](practical_03.sql)

## Aim
To perform DDL table management operations (`ALTER`, `RENAME`, `DROP`, `TRUNCATE`) and logical database backup/restore using `mysqldump`.

## How to Run
```bash
# 1. Run table management SQL
mysql -u root -p < practical_03.sql

# 2. Backup database (run in OS Terminal, NOT inside mysql> prompt)
mysqldump -u root -p college_mgmt > college_mgmt_backup.sql

# 3. Restore database
mysql -u root -p college_mgmt < college_mgmt_backup.sql
```

## `DELETE` vs `TRUNCATE` vs `DROP`
| Command | Removes Rows? | Keeps Structure? | Can Rollback? |
| :--- | :---: | :---: | :---: |
| `DELETE` (DML) | Yes (filtered with `WHERE`) | Yes | Yes (in transaction) |
| `TRUNCATE` (DDL) | All rows | Yes | No (implicit commit) |
| `DROP` (DDL) | All rows + table | No | No (implicit commit) |

## Common Mistakes & Real-Database Consequences
| Mistake | Real-Database Consequence |
| :--- | :--- |
| Running `mysqldump` **inside** the `mysql>` prompt | Syntax error — `mysqldump` is an OS shell command |
| Running `DROP TABLE` / `TRUNCATE` without a backup | **Permanent, irreversible data loss** (DDL auto-commits in MySQL!) |
| Dropping a parent table referenced by a `FOREIGN KEY` | Blocked with `Cannot delete or update a parent row` / FK error |
| Restoring a dump without creating the target DB first | Fails with `Unknown database` |
| Never testing backups by restoring them | Empty/corrupt backup files go unnoticed until a real disaster |

## Practice & Viva Questions
1. Add `EMAIL VARCHAR(50)`, rename `NAME` to `FULLNAME`, modify `MARKS` to `DECIMAL(5,2)`.
2. Write backup & restore commands for a database named `training`.
3. **Viva:** Difference between `DROP` and `TRUNCATE`? Can `TRUNCATE` be rolled back?
