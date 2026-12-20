# Practical 08: Views, Transactions (`COMMIT` / `ROLLBACK`) & User Privileges

> **Source handout:** [`osdbms-practical-08.pdf`](osdbms-practical-08.pdf) · **SQL script:** [`practical_08.sql`](practical_08.sql)

## Aim
To create and manage SQL Views (with and without `WITH CHECK OPTION`), control transactions using `START TRANSACTION`, `COMMIT`, and `ROLLBACK`, and assign/remove MySQL user privileges using `GRANT` and `REVOKE`.

## How to Run
```bash
mysql -u root -p < practical_08.sql
```

*(Note: The intentional invalid `CHECK OPTION` insert is commented out in `practical_08.sql` so the whole script executes cleanly — uncomment it to observe `ERROR 1369: CHECK OPTION failed`.)*

## Common Mistakes & Real-Database Consequences
| Mistake | Real-Database Consequence |
| :--- | :--- |
| **Forgetting `SET autocommit = 0` or `START TRANSACTION`** | Every `INSERT`/`UPDATE`/`DELETE` saves immediately — `ROLLBACK` does nothing! |
| Trying to `ROLLBACK` after `COMMIT` (or after DDL like `DROP`/`CREATE`) | Changes are already permanent and **cannot be undone** |
| Inserting into a view without `WITH CHECK OPTION` | Lets invalid rows "disappear" from the view while still polluting the base table |
| Leaving `SET autocommit = 0` on and forgetting to `COMMIT` | Other sessions never see updates, and held locks can block the application |
| Granting `ALL PRIVILEGES` with weak passwords (`'test123'`) in production | Severe security vulnerability — any compromised account can drop the whole database |

## Practice & Viva Questions
1. Create a view for `Platinum` members and one showing `member_name` + `Total_Fee`.
2. Create a `SAVEPOINT` inside a transaction and roll back to it.
3. **Viva:** Can dropping a view delete base table data? What happens when `autocommit` is ON?
