# Programmable Objects

> Reusable server-side code: views, stored procedures, functions, and triggers.

## Overview
Programmable objects encapsulate logic in the database for reuse, security, and
performance.

## Key concepts
- Views: named `SELECT`s; can be indexed (materialized) for performance.
- Stored procedures: parameterized batches; support control flow and transactions.
- Functions: scalar, inline table-valued (iTVF, usually fastest), multi-statement TVF.
- Triggers: `AFTER`/`INSTEAD OF` DML triggers and DDL triggers.
- `CREATE OR ALTER` simplifies deployment of these objects.

## Common patterns / scripts
_Add `.sql` examples to this folder and link them here._

## Gotchas
- Scalar UDFs can severely hurt performance (mitigated by inlining in SQL Server 2019+).
- Keep trigger logic small and set-based; triggers fire per statement, not per row.

## References
- https://learn.microsoft.com/en-us/sql/relational-databases/stored-procedures/stored-procedures-database-engine
- https://learn.microsoft.com/en-us/sql/relational-databases/user-defined-functions/user-defined-functions
