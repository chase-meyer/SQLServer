-- Purpose: Investigate and release blocking locks on a table.
-- Reference: https://everyething.com/how-to-release-or-remove-lock-on-a-table-SQL-server
--
-- SQL Server locks are held for the duration of a transaction. A "stuck" lock is
-- almost always caused by an open transaction that was never committed or rolled
-- back. The correct way to "release" a lock is to end the owning transaction --
-- either let it finish, COMMIT/ROLLBACK it, or (as a last resort) KILL its session.

-------------------------------------------------------------------------------
-- 1. Reproduce a blocking scenario (for testing only -- do NOT run in prod)
-------------------------------------------------------------------------------
-- In session A, start a transaction and leave it open:
--   BEGIN TRANSACTION;
--   DELETE TOP (1) FROM dbo.MyTable;
--   -- (do not COMMIT/ROLLBACK yet)
--
-- In session B, this SELECT will block until session A's transaction ends:
--   SELECT * FROM dbo.MyTable;

-------------------------------------------------------------------------------
-- 2. Find current locks on a specific table
-------------------------------------------------------------------------------
DECLARE @TableName SYSNAME = N'MyTable';   -- change to the table you are investigating

SELECT
    OBJECT_NAME(p.object_id) AS table_name,
    dtl.resource_type,
    dtl.request_mode,
    dtl.request_status,
    dtl.request_session_id
FROM sys.dm_tran_locks AS dtl
JOIN sys.partitions AS p
    ON dtl.resource_associated_entity_id = p.hobt_id
WHERE OBJECT_NAME(p.object_id) = @TableName;

-------------------------------------------------------------------------------
-- 3. Identify blocking chains (who is blocking whom)
-------------------------------------------------------------------------------
SELECT
    r.session_id            AS blocked_session_id,
    r.blocking_session_id,
    r.wait_type,
    r.wait_time,
    r.wait_resource,
    t.text                  AS blocked_query
FROM sys.dm_exec_requests AS r
CROSS APPLY sys.dm_exec_sql_text(r.sql_handle) AS t
WHERE r.blocking_session_id <> 0;

-------------------------------------------------------------------------------
-- 4. Release the lock
-------------------------------------------------------------------------------
-- Preferred: switch to the owning session and COMMIT or ROLLBACK its transaction.
--
-- Last resort: forcibly terminate the owning session (this ROLLS BACK its work).
-- Replace 99 with the blocking_session_id found above. Use with caution.
--   KILL 99;
