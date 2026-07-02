# Indexes & Constraints

> Structures that enforce data integrity and accelerate queries.

## Overview
Constraints enforce correctness (keys, uniqueness, valid values); indexes speed up
lookups and ordering.

## Key concepts
- Constraints: `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `CHECK`, `DEFAULT`.
- Indexes: clustered (defines physical order, one per table) vs nonclustered.
- Covering indexes with `INCLUDE` columns avoid key lookups.
- Filtered indexes index a subset of rows via a `WHERE` predicate.
- Watch fragmentation and fill factor for maintenance.

## Common patterns / scripts
_Add `.sql` examples to this folder and link them here (missing-index DMVs, rebuild/reorganize)._

## Gotchas
- Too many indexes slow down writes and bloat storage.
- A PRIMARY KEY creates a clustered index by default (unless one already exists).
- Foreign keys should generally be backed by an index on the referencing column.

## References
- https://learn.microsoft.com/en-us/sql/relational-databases/indexes/indexes
- https://learn.microsoft.com/en-us/sql/relational-databases/tables/primary-and-foreign-key-constraints
