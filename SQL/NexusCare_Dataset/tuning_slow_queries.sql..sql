USE NexusCare;
GO
SET STATISTICS IO ON;
SET STATISTICS TIME ON; 

SELECT AppointmentID, AppointmentDateTime, AppointmentType, Status
FROM dbo.Appointments
WHERE PatientID = 4521
ORDER BY AppointmentDateTime DESC;


SELECT StaffID, COUNT(*) AS Completed
FROM dbo.Appointments
WHERE AppointmentDateTime >= '2025-03-01'
  AND AppointmentDateTime <  '2025-04-01'
  AND Status = 'Completed'
GROUP BY StaffID
ORDER BY Completed DESC;

SELECT l.LocationName, a.AppointmentType, COUNT(*) AS Total
FROM dbo.Appointments a
JOIN dbo.Locations l ON l.LocationID = a.LocationID
WHERE a.Status = 'No-Show'
GROUP BY l.LocationName, a.AppointmentType
ORDER BY Total DESC;




