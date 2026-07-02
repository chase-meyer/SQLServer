# Aggregations

> Summarizing rows into grouped results with aggregate functions.

## Overview
Aggregations collapse many rows into summary values, optionally grouped by one or
more columns with `GROUP BY` and filtered with `HAVING`.

## Key concepts
- Core functions: `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `STRING_AGG`.
- `GROUP BY` defines the grouping columns; `HAVING` filters groups (after aggregation).
- `WHERE` filters rows *before* aggregation; `HAVING` filters *after*.
- Advanced grouping: `GROUPING SETS`, `ROLLUP`, `CUBE`, and `GROUPING()`.
- `COUNT(*)` counts rows; `COUNT(col)` ignores NULLs; `COUNT(DISTINCT col)` dedupes.

## Common patterns / scripts
_Add `.sql` examples to this folder and link them here._

## Gotchas
- Every non-aggregated column in the SELECT must appear in `GROUP BY`.
- Aggregates ignore NULLs (except `COUNT(*)`), which can surprise averages.

## References
- https://learn.microsoft.com/en-us/sql/t-sql/functions/aggregate-functions-transact-sql
- https://learn.microsoft.com/en-us/sql/t-sql/queries/select-group-by-transact-sql
