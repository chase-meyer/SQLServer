# Window Functions

> Calculations across a set of rows related to the current row, via `OVER()`.

## Overview
Window (analytic) functions compute values over a "window" of rows without collapsing
them the way `GROUP BY` does.

## Key concepts
- The `OVER()` clause with `PARTITION BY` and `ORDER BY`.
- Ranking: `ROW_NUMBER`, `RANK`, `DENSE_RANK`, `NTILE`.
- Offset: `LAG`, `LEAD`, `FIRST_VALUE`, `LAST_VALUE`.
- Aggregates as windows: `SUM(...) OVER (...)` for running totals / moving averages.
- Frames: `ROWS`/`RANGE BETWEEN ... AND ...`.

## Common patterns / scripts
_Add `.sql` examples to this folder and link them here (dedupe, running total, top-N per group)._

## Gotchas
- `LAST_VALUE` needs an explicit frame (`ROWS BETWEEN ... UNBOUNDED FOLLOWING`) to
  behave as expected.
- Default frame with `ORDER BY` is `RANGE UNBOUNDED PRECEDING`, which can surprise you.

## References
- https://learn.microsoft.com/en-us/sql/t-sql/queries/select-over-clause-transact-sql
