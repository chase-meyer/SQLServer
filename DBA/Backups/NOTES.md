# Backups & Restore

> Backup strategy, restore, and history verification.

## Overview
A backup is only as good as your ability to restore it. Design a strategy around
your recovery model and RPO/RTO targets, then test restores regularly.

## Scripts in this folder
- `SetBackups.sql` - example full + differential schedule and old-file cleanup.
- `CheckBackupHistory.sql` - query `msdb` backup history (and correlate to Agent jobs).
- `DuplicateDatabase.sql` - clone a database via `BACKUP` + `RESTORE ... WITH MOVE`.

## Key concepts
- Backup types: Full, Differential, Transaction Log (Log requires FULL/BULK_LOGGED).
- Recovery models: SIMPLE (no log backups / no point-in-time), FULL, BULK_LOGGED.
- Verify with `RESTORE VERIFYONLY` and `WITH CHECKSUM`; keep an unbroken log chain.

## Gotchas
- `SetBackups.sql` uses `xp_cmdshell` for cleanup -- it is disabled by default and a
  security risk. Prefer SQL Server Agent, Ola Hallengren's Maintenance Solution, or
  a maintenance plan for production.
- Test your restores; untested backups are not a recovery plan.

## References
- https://learn.microsoft.com/en-us/sql/relational-databases/backup-restore/back-up-and-restore-of-sql-server-databases
