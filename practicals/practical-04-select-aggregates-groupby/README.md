# Practical 04: Simple SELECT, Aggregate Functions & GROUP BY Analysis

> **Source handout:** [`osdbms-practical-04.pdf`](osdbms-practical-04.pdf) · **SQL script:** [`practical_04.sql`](practical_04.sql)

## Aim
To run filtered `SELECT` queries, summarize records with aggregate functions (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`), and group results using `GROUP BY` and `HAVING`.

## How to Run
```bash
mysql -u root -p < practical_04.sql
```

## Key Outputs
| Department | `Student_Count` | `Avg_Marks` | `Total_Marks` |
| :--- | :---: | :---: | :---: |
| `IT` | 3 | 71.00 | 213 |
| `CS` | 2 | 88.50 | 177 |

## Common Mistakes & Real-Database Consequences
| Mistake | Real-Database Consequence |
| :--- | :--- |
| Using `WHERE AVG(Marks) > 75` | Fails with `Invalid use of group function` (`WHERE` runs *before* grouping; use `HAVING`!) |
| Selecting non-grouped columns with `GROUP BY` | Fails in MySQL 8.0 (`ONLY_FULL_GROUP_BY`) or returns misleading arbitrary rows |
| Confusing `COUNT(*)` with `COUNT(column)` | `COUNT(column)` skips `NULL`s, producing undercounted reports |
| Forgetting `AVG()` ignores `NULL` | Can skew averages if missing scores aren't recorded as `0` vs absent |

## Practice & Viva Questions
1. Show names of students with marks `BETWEEN 70 AND 90`, or starting with `'R'`.
2. Display department-wise highest marks and distinct departments.
3. **Viva:** Difference between `WHERE` and `HAVING`? Can `GROUP BY` be used without an aggregate?
