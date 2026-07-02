# Common Table Expressions (CTEs)

> Named, temporary result sets defined with `WITH` to improve readability and enable recursion.

## Overview
A CTE is a named subquery that exists only for the duration of a single statement.
Use it to break complex queries into readable steps or to write recursive queries.

## Key concepts
- Syntax: `WITH cte_name AS ( ... ) SELECT ... FROM cte_name;`
- Multiple CTEs can be chained, separated by commas.
- Recursive CTEs have an anchor member, `UNION ALL`, and a recursive member.
- Use `OPTION (MAXRECURSION n)` to bound recursion (default 100).

## Common patterns / scripts
_Add `.sql` examples to this folder and link them here (e.g. hierarchy walks, dedup with ROW_NUMBER)._

## Gotchas
- A CTE is not materialized/cached; referencing it multiple times may re-execute it.
- The CTE must be the first statement or preceded by `;`.
- Runaway recursion errors usually mean a missing termination condition.

## References
- https://learn.microsoft.com/en-us/sql/t-sql/queries/with-common-table-expression-transact-sql
