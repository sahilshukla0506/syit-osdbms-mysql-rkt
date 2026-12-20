# Practical 10: `GROUP BY` / `HAVING` & Complex Queries (`ANY`, `ALL`, `EXISTS`)

> **Source handout:** [`osdbms-practical-10.pdf`](osdbms-practical-10.pdf) · **SQL script:** [`practical_10.sql`](practical_10.sql)

## Aim
To analyze grouped sales data using aggregate functions with `GROUP BY` and `HAVING`, and perform multi-level filtering with `ANY`, `ALL`, `EXISTS`, and `NOT EXISTS`.

## How to Run
```bash
mysql -u root -p < practical_10.sql
```

## Key Outputs
- **`total_sales` by city:** Mumbai `9500`, Pune `16000`, Nashik `3000`
- **`amount > ANY (Targets)`** (`> 3500`, min target): `Sahil`, `Aman`, `Neha`, `Tejas`
- **`amount > ALL (Targets)`** (`> 8000`, max target): `Tejas` (`9000`)

## Common Mistakes & Real-Database Consequences
| Mistake | Real-Database Consequence |
| :--- | :--- |
| Confusing `> ANY` with `> ALL` | `> ANY` checks against the *minimum* value; `> ALL` checks against the *maximum* — swapping them yields wrong executive/sales reports |
| `> ALL (subquery)` when subquery contains `NULL` | Always returns **zero rows** because comparisons with `NULL` evaluate to `UNKNOWN`! |
| Writing `HAVING` for row-level filters like `amount > 5000` | Filters *after* grouping/aggregation — gives wrong totals and runs slower than `WHERE` |
| Unindexed join/correlation keys (`emp_id`) | Makes `EXISTS` / `NOT EXISTS` slow on large production tables |

## Practice & Viva Questions
1. Display cities where total sales exceed `10000` and cities having more than 1 employee.
2. Display employees exceeding the target of `emp_id = 4`.
3. **Viva:** Difference between `ANY` and `ALL`? Why is `EXISTS` efficient on large tables?
