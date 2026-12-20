# Practical 06: JOINs (`INNER`, `LEFT`, `RIGHT`, `FULL OUTER`, `CROSS`) & `UNION`

> **Source handout:** [`osdbms-practical-06.pdf`](osdbms-practical-06.pdf) · **SQL script:** [`practical_06.sql`](practical_06.sql)

## Aim
To combine data across related tables using `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, `FULL OUTER JOIN` (emulated via `UNION` in MySQL), `CROSS JOIN`, and `UNION`.

## How to Run
```bash
mysql -u root -p < practical_06.sql
```

## Quick Comparison
| Join Type | Output on `Employees` & `Departments` |
| :--- | :--- |
| `INNER JOIN` | `Alice–HR`, `Bob–IT` (2 rows) |
| `LEFT JOIN` | `Alice–HR`, `Bob–IT`, `Charlie–NULL` (3 rows) |
| `RIGHT JOIN` | `Alice–HR`, `Bob–IT`, `NULL–Marketing` (3 rows) |
| `FULL OUTER JOIN` (`UNION`) | All 4 rows above (matched + unmatched from both sides) |
| `CROSS JOIN` | `3 × 3 = 9` combinations |
| `UNION` | Unique `DeptID` values: `101`, `102`, `NULL`, `103` |

## Common Mistakes & Real-Database Consequences
| Mistake | Real-Database Consequence |
| :--- | :--- |
| Writing `FULL OUTER JOIN` directly in MySQL | Syntax error — MySQL does not support `FULL OUTER JOIN` natively (use `LEFT JOIN ... UNION ... RIGHT JOIN`) |
| Omitting the `ON` condition in a join | Accidental **Cartesian product** — joining two 10,000-row tables produces **100 million rows** and can crash/freeze the DB server |
| Ambiguous column name (`SELECT DeptID` instead of `e.DeptID`) | Fails with `Column 'DeptID' in field list is ambiguous` |
| Putting a filter on the right table inside `WHERE` after a `LEFT JOIN` | Silently turns the `LEFT JOIN` back into an `INNER JOIN`, dropping unmatched rows |
| Using `UNION` when duplicates matter (or `UNION ALL` is faster) | `UNION` drops duplicates and incurs an extra sort/deduplication cost |

## Practice & Viva Questions
1. List employees who do not belong to any department using `LEFT JOIN`.
2. Display employee count per department using `JOIN` + `GROUP BY`.
3. **Viva:** How is `FULL OUTER JOIN` implemented in MySQL? Why does `UNION` eliminate duplicates?
