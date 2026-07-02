# DML - Data Manipulation Language

> Reading and changing data with `SELECT`, `INSERT`, `UPDATE`, `DELETE`, `MERGE`.

## Overview
DML operates on the *rows* inside tables.

## Key concepts
- `INSERT ... VALUES`, `INSERT ... SELECT`, and `SELECT ... INTO`.
- `UPDATE ... FROM` and `DELETE ... FROM` for set-based, join-driven changes.
- The `OUTPUT` clause returns affected rows (great for auditing/capturing IDs).
- `MERGE` performs upserts in one statement (use with care -- see gotchas).

## Common patterns / scripts
_Add `.sql` examples to this folder and link them here._

## Gotchas
- Always wrap `UPDATE`/`DELETE` in a transaction (or preview with `SELECT`) first.
- `MERGE` has documented bugs/edge cases; many teams prefer explicit upsert logic.
- Set-based operations beat row-by-row cursors for performance.

## References
- https://learn.microsoft.com/en-us/sql/t-sql/queries/update-transact-sql
- https://learn.microsoft.com/en-us/sql/t-sql/queries/output-clause-transact-sql
