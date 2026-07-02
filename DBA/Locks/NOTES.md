# Locks & Blocking

> Diagnosing and resolving locking, blocking, and deadlocks.

## Overview
SQL Server uses locks to enforce isolation. Blocking happens when one session waits
on locks held by another; a deadlock is a cycle of mutual waits that the engine
resolves by killing a victim.

## Scripts in this folder
- `release_lock.sql` - find locks on a table, identify blocking chains, and release them.

## Key concepts
- Lock granularity: row, page, table; lock modes: shared (S), exclusive (X), update (U).
- Blocking chains: `sys.dm_exec_requests.blocking_session_id`, `sys.dm_tran_locks`.
- Deadlocks: capture via the `system_health` Extended Events session or trace flag 1222.
- Reduce blocking with proper indexing, short transactions, and appropriate isolation
  levels (e.g. Read Committed Snapshot).

## Gotchas
- `KILL` rolls back the victim's transaction -- understand the impact before using it.

## References
- https://learn.microsoft.com/en-us/sql/relational-databases/sql-server-transaction-locking-and-row-versioning-guide
