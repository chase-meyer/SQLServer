# DCL - Data Control Language

> Managing permissions with `GRANT`, `REVOKE`, and `DENY`.

## Overview
DCL statements control *who can do what* on securables (databases, schemas,
tables, procedures, etc.).

## Key concepts
- `GRANT` gives a permission; `REVOKE` removes a previously granted/denied one;
  `DENY` explicitly blocks (and overrides `GRANT`).
- Precedence: `DENY` > `GRANT`. A single `DENY` wins over any `GRANT`.
- Common permissions: `SELECT`, `INSERT`, `UPDATE`, `DELETE`, `EXECUTE`, `CONTROL`.
- `WITH GRANT OPTION` lets the grantee pass the permission to others.

## Common patterns / scripts
_Add `.sql` examples to this folder and link them here._

## Gotchas
- Permissions apply to principals (users/roles), so prefer granting to roles.
- Ownership chaining can bypass object-level permission checks in procedures/views.

## References
- https://learn.microsoft.com/en-us/sql/t-sql/statements/grant-transact-sql
- https://learn.microsoft.com/en-us/sql/relational-databases/security/permissions-database-engine
