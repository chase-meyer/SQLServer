# TCL - Transaction Control Language

> Managing transactions with `BEGIN`, `COMMIT`, `ROLLBACK`, and savepoints.

## Overview
Transactions group statements into an all-or-nothing unit of work that preserves
the ACID properties.

## Key concepts
- `BEGIN TRANSACTION`, `COMMIT`, `ROLLBACK`; `SAVE TRANSACTION` for savepoints.
- `@@TRANCOUNT` tracks nesting depth; `XACT_STATE()` reports doomed transactions.
- Isolation levels: Read Uncommitted, Read Committed (default), Repeatable Read,
  Serializable, and Snapshot.
- `SET XACT_ABORT ON` rolls back the whole transaction on most runtime errors.

## Common patterns / scripts
_Add `.sql` examples to this folder and link them here (TRY/CATCH + transaction template)._

## Gotchas
- Nested `BEGIN TRAN` does not create independent transactions; only the outermost
  `COMMIT` actually commits.
- Long-running transactions hold locks and bloat the transaction log.

## References
- https://learn.microsoft.com/en-us/sql/t-sql/language-elements/transactions-transact-sql
- https://learn.microsoft.com/en-us/sql/t-sql/statements/set-transaction-isolation-level-transact-sql
