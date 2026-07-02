# SQL Server Archive

A curated, well-structured archive of everything for **administering and developing
in Microsoft SQL Server** — T-SQL query references, DBA runbooks, automation scripts,
and Azure SQL notes.

> Looking for the roadmap of how this repo is organized and where it's headed?
> See **[RECOMMENDATIONS.md](RECOMMENDATIONS.md)**.

## How this repo is organized

Each topic lives in its own folder containing a `NOTES.md` (concepts, gotchas, links)
alongside runnable `.sql` / `.ps1` scripts.

```
.
├── Queries/    T-SQL language reference, organized by category
├── DBA/        Database administration runbooks, scripts, and automation
└── Azure/      Azure SQL (Database, Managed Instance, SQL on VM) notes
```

## Queries — T-SQL reference

| Category | What's inside |
| --- | --- |
| [DDL](Queries/DDL/NOTES.md) | `CREATE` / `ALTER` / `DROP` / `TRUNCATE`, schema definition |
| [DML](Queries/DML/NOTES.md) | `INSERT` / `UPDATE` / `DELETE` / `MERGE`, `OUTPUT` |
| [DCL](Queries/DCL/NOTES.md) | `GRANT` / `REVOKE` / `DENY` permissions |
| [TCL](Queries/TCL/NOTES.md) | Transactions, savepoints, isolation levels |
| [Joins](Queries/Joins/NOTES.md) | Inner/outer/cross joins, `APPLY` |
| [Subqueries](Queries/Subqueries/NOTES.md) | Scalar, correlated, `EXISTS` / `IN` |
| [CTEs](Queries/CTEs/NOTES.md) | `WITH`, recursive CTEs |
| [Aggregations](Queries/Aggregations/NOTES.md) | `GROUP BY` / `HAVING`, `ROLLUP` / `CUBE` |
| [Window Functions](Queries/WindowFunctions/NOTES.md) | `OVER()`, ranking, `LAG` / `LEAD` |
| [Set Operations](Queries/SetOperations/NOTES.md) | `UNION` / `INTERSECT` / `EXCEPT` |
| [Indexes & Constraints](Queries/IndexesConstraints/NOTES.md) | Keys, indexes, `CHECK` / `DEFAULT` |
| [Programmable Objects](Queries/ProgrammableObjects/NOTES.md) | Views, procs, functions, triggers |
| [Security](Queries/Security/NOTES.md) | Logins/users, roles, encryption, RLS |
| [Utilities](Queries/Utilities/NOTES.md) | DMV / catalog-view diagnostic queries |
| [Misc](Queries/Misc/NOTES.md) | Uncategorized snippets (staging area) |

## DBA — administration & operations

| Area | What's inside |
| --- | --- |
| [Backups](DBA/Backups/NOTES.md) | Backup strategy, restore, history checks |
| [Transaction Log Maintenance](DBA/TransactionLogMaintenance/NOTES.md) | Recovery models, log backups, shrinking |
| [Autogrowth & Autoshrink](DBA/AutogrowthAutoshrink/NOTES.md) | File growth settings and best practices |
| [Locks](DBA/Locks/NOTES.md) | Blocking / deadlock diagnosis and resolution |
| [Scripts](DBA/Scripts/NOTES.md) | PowerShell automation (`SqlServer` module) |

## Azure

| Topic | What's inside |
| --- | --- |
| [Azure SQL](Azure/NOTES.md) | Azure SQL Database, Managed Instance, SQL on VM |

## Conventions

- **One topic per folder**, each with a `NOTES.md` acting as that topic's index.
- **`NOTES.md`** captures concepts, gotchas, and reference links; **scripts** are runnable.
- Scripts use **placeholders** (e.g. `YourDatabaseName`) — review before running.
- **Never commit** secrets, connection strings, or backup/data files (see `.gitignore`).

## Safety note

These scripts are references. Many perform destructive or production-impacting
actions (backups, restores, file deletion, `KILL`, shrink). **Always review, and
test against a non-production instance first.**
