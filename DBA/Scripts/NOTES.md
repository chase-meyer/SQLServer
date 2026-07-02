# DBA PowerShell Scripts

> Automation helpers for SQL Server administration using the `SqlServer` PowerShell module.

## Overview
PowerShell scripts for repeatable admin tasks (inventory, backups/restores, file
management). They rely on the `SqlServer` module and, where noted, SMO.

## Scripts in this folder
- `Get-SqlServerInstances.ps1` - discover SQL Server instances.
- `Get-Databases.ps1` - list databases on an instance.
- `DatabaseFiles.ps1` - report on database data/log files.
- `BakFiles.ps1` - inventory / clean up `.bak` files (with size rollups by directory).
- `BackupRestoreDatabase.ps1` - back up and restore/copy a database between servers.

## Setup
```powershell
Install-Module -Name SqlServer -Scope CurrentUser
Import-Module SqlServer
```

## Gotchas
- Never hard-code credentials/passwords in scripts. Use `Get-Credential`, Windows
  auth, or a secret store (e.g. `SecretManagement`).
- Test destructive scripts (file deletion, restore-with-replace) against non-prod first.

## References
- https://learn.microsoft.com/en-us/powershell/sql-server/sql-server-powershell
