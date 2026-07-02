# Azure SQL

> Running SQL Server workloads in Azure: Azure SQL Database, Managed Instance, and SQL Server on VMs.

## Overview
Azure offers SQL as PaaS (Azure SQL Database, SQL Managed Instance) and IaaS (SQL
Server on Azure VMs). Each trades control for managed convenience differently.

## Key concepts
- Azure SQL Database: single databases / elastic pools; most PaaS features, some
  T-SQL surface-area limits.
- SQL Managed Instance: near-100% engine compatibility for lift-and-shift.
- SQL Server on Azure VM: full control, you manage OS/patching/backups.
- Purchasing models: DTU vs vCore; serverless auto-scaling; Hyperscale for very large DBs.
- Built-in HA, automated backups, Point-in-Time Restore, and geo-replication.
- Security: Microsoft Entra (Azure AD) auth, firewall rules / private endpoints, TDE on by default.

## Common patterns / scripts
_Add provisioning (az CLI / T-SQL), DTU sizing, and connectivity notes here._

## References
- https://learn.microsoft.com/en-us/azure/azure-sql/
- https://learn.microsoft.com/en-us/azure/azure-sql/database/features-comparison
