# Subqueries

> Queries nested inside another query.

## Overview
A subquery returns data used by the outer query -- as a scalar value, a list, or a
derived table.

## Key concepts
- Scalar subqueries return a single value (usable in SELECT/WHERE).
- Multi-row subqueries with `IN`, `ANY`, `ALL`.
- Correlated subqueries reference the outer query and run per outer row.
- `EXISTS` / `NOT EXISTS` for existence checks (often faster than `IN`).
- Derived tables: subqueries in the `FROM` clause.

## Common patterns / scripts
_Add `.sql` examples to this folder and link them here._

## Gotchas
- `NOT IN` with a NULL in the list returns no rows -- prefer `NOT EXISTS`.
- Correlated subqueries can be slow; a join or window function may be better.

## References
- https://learn.microsoft.com/en-us/sql/relational-databases/performance/subqueries
