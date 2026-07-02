# Recommendations: Building the Ultimate SQL Server Archive

Your goal is a clean, well-structured, easily accessible archive of everything you
need to **administer and develop** in Microsoft SQL Server. This document is the
roadmap. Some items below have already been applied in this PR (marked
**✅ Done in this PR**); the rest are proposed next steps, ordered by impact.

---

## 1. What this PR already changed

- **✅ Fixed the misspelled folder** `DBA/TansactionLogMaintanence` →
  `DBA/TransactionLogMaintenance` (and normalized its `Readme.md` → `NOTES.md`).
- **✅ Cleaned `DBA/Locks/release_lock.sql`**, which had five duplicated/garbled
  copies of the same block; replaced with a clear find-locks → find-blocking-chain →
  release workflow.
- **✅ Reworked `.gitignore`** to ignore real risks (`.bak`/`.mdf`/`.ldf`, secrets,
  build output) while *tracking* your text notes (the old rules ignored `*.txt`).
- **✅ Filled every empty `NOTES.md`** (16 files) with a consistent template
  (Overview → Key concepts → Common patterns → Gotchas → References).
- **✅ Added `NOTES.md`** to DBA subfolders that lacked one (Backups, Locks, Scripts).
- **✅ Rewrote `README.md`** into a navigable index with linked tables for every topic.

---

## 2. Structure & organization

**Adopt one consistent pattern everywhere:** one topic per folder, each with a
`NOTES.md` index plus runnable scripts. This is now true across the repo — keep it up.

Recommendations:

- **Standardize naming.** Files are currently a mix of `snake_case.sql`,
  `PascalCase.sql`, and `Pascal-Case.ps1`. Pick one convention per language
  (suggestion: `kebab-case.sql` for scripts, `Verb-Noun.ps1` for PowerShell per the
  official cmdlet convention) and apply it consistently.
- **Consider a top-level split by intent** as the archive grows:
  - `Development/` — T-SQL language reference (today's `Queries/`).
  - `Administration/` — DBA runbooks & scripts (today's `DBA/`).
  - `Cloud/` — Azure (and potentially other platforms).
  - `Performance/` — a dedicated home for tuning (see §3).
- **Promote `Queries/Misc`** items into real categories as they accumulate; keep Misc
  small.
- **Add a `snippets/` or `templates/`** area for reusable boilerplate (error-handling
  procedure template, transaction template, standard header comment block).

## 3. High-value content gaps to fill

The archive is strong on backups/log maintenance. The biggest missing pillars for an
"ultimate" reference:

- **Performance tuning & troubleshooting** (highest impact):
  - Execution plans (reading them, plan cache DMVs).
  - Wait statistics (`sys.dm_os_wait_stats`) and the "waits and queues" methodology.
  - Index tuning: missing-index DMVs, unused/duplicate indexes, fragmentation,
    fill factor, rebuild vs reorganize.
  - Statistics: auto-update, sampling, when to update manually.
  - Query Store, Parameter Sniffing, and plan forcing.
  - `tempdb` configuration and contention.
- **Index maintenance automation** — reference / vendor in
  [Ola Hallengren's Maintenance Solution](https://ola.hallengren.com/) and
  [Brent Ozar's First Responder Kit](https://www.brentozar.com/first-aid/)
  (`sp_Blitz`, `sp_BlitzIndex`, `sp_WhoIsActive`).
- **High Availability / Disaster Recovery** — Always On Availability Groups, log
  shipping, replication, failover clustering.
- **Monitoring & health checks** — Extended Events, `system_health` session, Agent
  job monitoring, disk/space alerts.
- **Corruption handling** — `DBCC CHECKDB`, `PAGE_VERIFY CHECKSUM`, recovery workflow.
- **Security deep-dives** — TDE, Always Encrypted, auditing, least-privilege recipes,
  finding orphaned users.
- **Development topics** — error handling (`TRY/CATCH` + transactions), dynamic SQL
  (safely, with `sp_executesql`), JSON/XML, temporal tables, string/date functions,
  `sqlcmd`/`bcp` usage.
- **Data types & collation** reference — a common source of subtle bugs.

## 4. Quality & correctness

- **Parameterize and header every script.** Standardize a top-of-file comment block:
  purpose, author/date, target version, and a "destructive?" flag. Most scripts
  already have good intro comments — make it uniform.
- **Guard destructive scripts.** `DBA/Backups/SetBackups.sql` uses `xp_cmdshell`
  (disabled by default, security-sensitive). Add a warning and point to Agent/Ola's
  solution as the production-grade alternative.
- **Never store credentials.** `DBA/Scripts/BackupRestoreDatabase.ps1` has empty
  password placeholders in-script — standardize on `Get-Credential` / Windows auth /
  a secret store, and document it (now noted in `DBA/Scripts/NOTES.md`).
- **Validate scripts against a real instance.** Consider a lightweight check that runs
  each `.sql` through a parser/linter (see §6) so nothing rots.

## 5. Discoverability & accessibility

- **The README index** (added) is the front door — keep the tables in sync as you add
  folders. A simple script can regenerate the index from the folder tree if desired.
- **Tag scripts** with a one-line `-- Tags: performance, index, dmv` header so you can
  `grep`/search by concept across the whole repo.
- **Add a `CONTRIBUTING.md`** documenting the folder/naming/header conventions so
  future-you (or collaborators) keep it consistent.
- **Cross-link** related notes (e.g. Log Maintenance ↔ Backups ↔ Recovery models).
- Consider **GitHub features**: enable the wiki or GitHub Pages if you want a browsable
  site, and use topics/labels on the repo.

## 6. Automation & hygiene (optional but powerful)

- **CI linting/formatting**: add a GitHub Action running a T-SQL formatter/linter
  (e.g. `sqlfluff` with the `tsql` dialect) and `markdownlint` for the notes.
- **Link checking**: a scheduled Action (e.g. `lychee`) to catch dead reference links.
- **`.editorconfig`**: enforce consistent indentation/encoding across `.sql`/`.ps1`/`.md`.
- **PR template**: a short checklist ("tested against a non-prod instance? placeholders
  used? no secrets?").

## 7. Suggested target layout (illustrative)

```
.
├── README.md                  # navigable index (done)
├── RECOMMENDATIONS.md         # this file
├── CONTRIBUTING.md            # conventions (proposed)
├── Development/               # (rename of Queries/)
│   ├── DDL/ DML/ DCL/ TCL/ ...
│   ├── Performance/           # NEW: plans, waits, indexing, Query Store
│   ├── ErrorHandling/         # NEW
│   └── Snippets/              # NEW: reusable templates
├── Administration/            # (rename of DBA/)
│   ├── Backups/ TransactionLogMaintenance/ Locks/ ...
│   ├── HADR/                  # NEW: Always On, log shipping, replication
│   ├── Monitoring/            # NEW: XEvents, health checks
│   ├── Corruption/            # NEW: DBCC CHECKDB workflows
│   └── Scripts/               # PowerShell automation
└── Cloud/
    └── Azure/                 # Azure SQL DB / MI / VM
```

> The renames in §7 are **not** applied in this PR to avoid churn — adopt them when
> you're ready. The rest of the recommendations can be tackled incrementally, one
> folder/topic at a time.
