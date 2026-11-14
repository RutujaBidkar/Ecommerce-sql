USE NexusCare;
BEGIN TRAN;
UPDATE dbo.Staff SET Role = 'Doctor' WHERE StaffID = 1;
WAITFOR DELAY '00:00:10';
UPDATE dbo.Patients SET City = 'Nagpur' WHERE PatientID = 1;
COMMIT;

SELECT xdr.value('@timestamp','datetime2') AS deadlock_time,
       xdr.query('.') AS deadlock_graph
FROM (SELECT CAST(st.target_data AS xml) AS td
      FROM sys.dm_xe_session_targets st
      JOIN sys.dm_xe_sessions s ON s.address = st.event_session_address
      WHERE s.name = 'system_health' AND st.target_name = 'ring_buffer') x
CROSS APPLY td.nodes('RingBufferTarget/event[@name="xml_deadlock_report"]') AS t(xdr);