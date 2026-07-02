# Set Operations

> Combining result sets with `UNION`, `UNION ALL`, `INTERSECT`, and `EXCEPT`.

## Overview
Set operators combine the rows of two or more queries that have compatible columns.

## Key concepts
- `UNION`: combines and removes duplicates (sorts -> extra cost).
- `UNION ALL`: combines and keeps duplicates (faster; prefer when dupes are fine).
- `INTERSECT`: rows present in both queries.
- `EXCEPT`: rows in the first query but not the second.

## Common patterns / scripts
_Add `.sql` examples to this folder and link them here._

## Gotchas
- All queries must have the same number of columns with compatible types.
- Only the final query may have an `ORDER BY`.
- `INTERSECT`/`EXCEPT` treat NULLs as equal (unlike a `=` comparison).

## References
- https://learn.microsoft.com/en-us/sql/t-sql/language-elements/set-operators-union-transact-sql
