USE NexusCare;
GO

-- For Query A: patient history, already sorted by date
CREATE NONCLUSTERED INDEX IX_Appointments_Patient_Date
ON dbo.Appointments (PatientID, AppointmentDateTime DESC)
INCLUDE (AppointmentType, Status);

-- For Query B: status + date range, grouped by staff
CREATE NONCLUSTERED INDEX IX_Appointments_Status_Date
ON dbo.Appointments (Status, AppointmentDateTime)
INCLUDE (StaffID);

-- For Query C: no-show counts by location and type
CREATE NONCLUSTERED INDEX IX_Appointments_Status_Location_Type
ON dbo.Appointments (Status, LocationID, AppointmentType);
GO


SELECT i.name AS IndexName,
       SUM(ps.used_page_count) * 8 / 1024 AS SizeMB
FROM sys.dm_db_partition_stats ps
JOIN sys.indexes i ON i.object_id = ps.object_id AND i.index_id = ps.index_id
WHERE ps.object_id = OBJECT_ID('dbo.Appointments')
GROUP BY i.name;