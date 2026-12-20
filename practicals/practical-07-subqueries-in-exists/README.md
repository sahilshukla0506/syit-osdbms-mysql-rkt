# Practical 07: Subqueries Using `IN`, `EXISTS` & `NOT EXISTS`

> **Source handout:** [`osdbms-practical-07.pdf`](osdbms-practical-07.pdf) · **SQL script:** [`practical_07.sql`](practical_07.sql)

## Aim
To write non-correlated (`IN`) and correlated (`EXISTS`, `NOT EXISTS`) subqueries to filter records across related tables.

## How to Run
```bash
mysql -u root -p < practical_07.sql
```

## Common Mistakes & Real-Database Consequences
| Mistake | Real-Database Consequence |
| :--- | :--- |
| **Using `NOT IN` when the subquery can return `NULL`** | **Returns ZERO rows silently!** (Always prefer `NOT EXISTS` for "find missing records" queries) |
| Using `=` instead of `IN` when subquery returns multiple rows | Fails with `Subquery returns more than 1 row` |
| Missing table alias correlation (`WHERE r.student_id = s.student_id`) | `EXISTS` returns `TRUE` for every row as long as the table is non-empty! |
| Poorly indexed correlated subqueries on millions of rows | Can cause severe query slowdowns (consider `JOIN` or proper indexes) |

## Practice & Viva Questions
1. Find students who appeared in **both** `DBMS` and `Java` using `EXISTS`.
2. Display students with marks equal to the highest `DBMS` score using a subquery.
3. **Viva:** Difference between `IN` and `EXISTS`? What happens if a `NOT IN` subquery returns `NULL`?
