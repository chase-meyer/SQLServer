# Joins

> Combining rows from multiple tables based on related columns.

## Overview
Joins relate rows across tables. The join type controls which unmatched rows are kept.

## Key concepts
- `INNER JOIN`: only matching rows.
- `LEFT` / `RIGHT` / `FULL OUTER JOIN`: keep unmatched rows from one/both sides.
- `CROSS JOIN`: Cartesian product.
- `CROSS APPLY` / `OUTER APPLY`: join to a table-valued expression per row.
- Self-joins relate a table to itself (e.g. employee -> manager).

## Common patterns / scripts
_Add `.sql` examples to this folder and link them here._

## Gotchas
- Filtering an outer-joined table in `WHERE` (instead of the `ON`) silently turns it
  into an inner join.
- Missing/incorrect join predicates cause accidental Cartesian explosions.

## References
- https://learn.microsoft.com/en-us/sql/relational-databases/performance/joins
- https://learn.microsoft.com/en-us/sql/t-sql/queries/from-transact-sql
