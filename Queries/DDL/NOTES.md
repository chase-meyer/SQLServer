# DDL - Data Definition Language

> Defining and changing database structure with `CREATE`, `ALTER`, `DROP`, `TRUNCATE`.

## Overview
DDL statements create and modify schema objects: databases, schemas, tables,
indexes, views, and more.

## Key concepts
- `CREATE` / `ALTER` / `DROP` for objects; `TRUNCATE TABLE` for fast row removal.
- Data types, `NULL`/`NOT NULL`, `IDENTITY`, computed columns, and defaults.
- Schemas group objects and are a security/namespacing boundary.
- `DROP ... IF EXISTS` and `CREATE OR ALTER` simplify idempotent scripts.

## Common patterns / scripts
_Add `.sql` examples to this folder and link them here._

## Gotchas
- `TRUNCATE` is minimally logged and cannot be used with FKs referencing the table.
- Most DDL is transactional in SQL Server (can be rolled back), unlike some engines.

## References
- https://learn.microsoft.com/en-us/sql/t-sql/statements/statements
- https://learn.microsoft.com/en-us/sql/t-sql/statements/create-table-transact-sql
