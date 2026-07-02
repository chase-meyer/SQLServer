# Security

> Authentication, authorization, and data protection in SQL Server.

## Overview
Security spans *who can connect* (logins/users), *what they can do* (roles/permissions),
and *how data is protected* (encryption, masking, row-level security).

## Key concepts
- Logins (server level) vs users (database level); contained database users.
- Fixed server/database roles and custom roles; principle of least privilege.
- Schemas as a permission boundary.
- Encryption: TDE (at rest), Always Encrypted, column encryption, TLS (in transit).
- Row-Level Security (RLS) and Dynamic Data Masking.

## Common patterns / scripts
_Add `.sql` examples to this folder and link them here (audit permissions, orphaned users)._

## Gotchas
- Orphaned users occur when a login's SID no longer matches its database user.
- `sa` and sysadmin membership should be tightly controlled and audited.

## References
- https://learn.microsoft.com/en-us/sql/relational-databases/security/security-center-for-sql-server-database-engine-and-azure-sql-database
