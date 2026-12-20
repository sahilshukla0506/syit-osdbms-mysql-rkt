# Practical 05: String, Mathematical & Date Functions in SQL

> **Source handout:** [`osdbms-practical-05.pdf`](osdbms-practical-05.pdf) · **SQL script:** [`practical_05.sql`](practical_05.sql) · **Extra sheet:** [`practice/mysql-functions-practice.pdf`](../../practice/mysql-functions-practice.pdf)

## Aim
To use built-in MySQL string (`CONCAT`, `LENGTH`, `UPPER`, `LOWER`, `LEFT`, `RIGHT`, `MID`, `REPLACE`, `TRIM`, `REVERSE`, `STRCMP`), mathematical (`ABS`, `CEIL`, `FLOOR`, `MOD`, `POW`, `SQRT`, `ROUND`, `TRUNCATE`), and date (`ADDDATE`, `DATEDIFF`, `TIMESTAMPDIFF`, `DAY`, `MONTH`, `YEAR`, `NOW`) functions.

## How to Run
```bash
mysql -u root -p < practical_05.sql
```

## Common Mistakes & Real-Database Consequences
| Mistake | Real-Database Consequence |
| :--- | :--- |
| Using `CONCAT()` when one column may be `NULL` | Entire result becomes `NULL` (use `CONCAT_WS()` or `IFNULL()` in production!) |
| Confusing `ROUND(7.89, 1)` (`7.9`) with `TRUNCATE(7.89, 1)` (`7.8`) | Causes incorrect totals in invoices/tax calculations |
| Reversing argument order in `DATEDIFF(d1, d2)` | Returns a negative number of days |
| Wrapping indexed columns in `YEAR(joining_date) = 2022` inside `WHERE` | Prevents MySQL from using indexes → slow full table scans on large tables |
| Passing non-ISO date strings (`'01-04-2022'`) | Parsed ambiguously or rejected — always use `'YYYY-MM-DD'` |

## Practice & Viva Questions
1. Extract first 3 letters and last 2 letters of each employee name.
2. Replace `"Pune"` with `"Pimpri-Chinchwad"` using `REPLACE()`.
3. **Viva:** Difference between `CONCAT` and `CONCAT_WS`? Difference between `ROUND` and `TRUNCATE`?
