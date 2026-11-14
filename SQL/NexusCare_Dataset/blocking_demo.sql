USE NexusCare;
-- Who is blocked, and by whom
SELECT r.session_id, r.blocking_session_id, r.wait_type, r.wait_time AS wait_ms,
       DB_NAME(r.database_id) AS db, t.text AS running_sql
FROM sys.dm_exec_requests r
CROSS APPLY sys.dm_exec_sql_text(r.sql_handle) t
WHERE r.blocking_session_id <> 0;

-- The head blocker: idle session holding an open transaction
SELECT session_id, login_name, status, open_transaction_count, last_request_start_time
FROM sys.dm_exec_sessions
WHERE open_transaction_count > 0;

-- The locks involved
SELECT request_session_id, resource_type, request_mode, request_status
FROM sys.dm_tran_locks
WHERE resource_database_id = DB_ID('NexusCare');