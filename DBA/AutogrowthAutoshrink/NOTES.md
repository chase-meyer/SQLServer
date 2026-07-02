# Autogrowth & Autoshrink

> Managing how database files grow, and why you should avoid autoshrink.

## Overview
Autogrowth controls how data/log files expand when full. Autoshrink automatically
reclaims free space -- and almost always causes fragmentation and churn. Prefer
right-sizing files and disabling autoshrink.

## Scripts in this folder
- `check_autogrowth.sql` - list databases/files with percentage growth or large increments.
- `change_autogrowth.sql` - set a fixed-size autogrowth increment (plus best-practice notes).

## Key concepts
- Set sensible initial file sizes to avoid frequent growth events.
- Prefer fixed-MB growth increments over percentage growth (predictable VLF counts).
- Enable Instant File Initialization (IFI) to speed up data-file growth (not log files).
- Disable autoshrink; shrink only deliberately when justified.

## References
- https://www.sqlshack.com/get-details-of-sql-server-database-growth-and-shrink-events/
- https://learn.microsoft.com/en-us/troubleshoot/sql/database-engine/database-file-operations/considerations-autogrow-autoshrink
