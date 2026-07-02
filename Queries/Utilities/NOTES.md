# Utilities

> Handy diagnostic and helper queries against system metadata (DMVs, catalog views).

## Overview
Reusable, ad-hoc scripts for inspecting and troubleshooting a server -- object
search, session activity, space usage, and more.

## Key concepts
- Catalog views: `sys.objects`, `sys.columns`, `sys.databases`, `sys.tables`.
- Dynamic Management Views (DMVs): `sys.dm_exec_requests`, `sys.dm_exec_sessions`,
  `sys.dm_os_wait_stats`, `sys.dm_db_index_usage_stats`.
- Built-ins: `sp_who2`, `sp_help`, `DBCC` commands.

## Common patterns / scripts
_Add `.sql` examples to this folder and link them here (find column across DB, active sessions)._

## References
- https://learn.microsoft.com/en-us/sql/relational-databases/system-dynamic-management-views/system-dynamic-management-views
- https://learn.microsoft.com/en-us/sql/relational-databases/system-catalog-views/catalog-views-transact-sql
