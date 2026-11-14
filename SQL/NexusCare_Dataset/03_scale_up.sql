USE NexusCare;
GO
SET NOCOUNT ON;
DECLARE @startID INT = (SELECT MAX(AppointmentID) FROM dbo.Appointments);
;WITH n AS (
    SELECT TOP (2000000) ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS rn
    FROM sys.all_objects a CROSS JOIN sys.all_objects b CROSS JOIN sys.all_objects c
)
INSERT dbo.Appointments (AppointmentID, PatientID, StaffID, LocationID, AppointmentDateTime, AppointmentType, Status, DurationMinutes)
SELECT @startID + rn,
       1 + ABS(CHECKSUM(rn, 1) % 10000),
       1 + ABS(CHECKSUM(rn, 2) % 200),
       1 + ABS(CHECKSUM(rn, 3) % 20),
       DATEADD(MINUTE, ABS(CHECKSUM(rn, 4) % 1051200), '2024-01-01'),
       CHOOSE(1 + ABS(CHECKSUM(rn, 5) % 6), 'Initial Assessment','Follow-up','Counselling','Medication Review','Group Session','Emergency'),
       CHOOSE(1 + ABS(CHECKSUM(rn, 6) % 4), 'Completed','Cancelled','No-Show','Scheduled'),
       CHOOSE(1 + ABS(CHECKSUM(rn, 7) % 4), 15, 30, 45, 60)
FROM n;
GO
SELECT COUNT(*) AS AppointmentRows,
       SUM(CASE WHEN Status IS NULL OR AppointmentType IS NULL THEN 1 ELSE 0 END) AS NullRows
FROM dbo.Appointments;
GO


SELECT COUNT(*) FROM dbo.Appointments WHERE Status IS NULL OR AppointmentType IS NULL;