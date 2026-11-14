USE NexusCare;
GO
DECLARE @path NVARCHAR(200) = N'D:/NexusCare_Dataset/';
DECLARE @sql NVARCHAR(MAX);
DECLARE @t TABLE (tbl NVARCHAR(50), f NVARCHAR(50), ord INT);
INSERT @t VALUES ('Locations','locations.csv',1),('Staff','staff.csv',2),('Patients','patients.csv',3),
                 ('Appointments','appointments.csv',4),('CaseNotes','case_notes.csv',5);
DECLARE @tbl NVARCHAR(50), @f NVARCHAR(50);
DECLARE c CURSOR FOR SELECT tbl, f FROM @t ORDER BY ord;
OPEN c; FETCH NEXT FROM c INTO @tbl, @f;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @sql = N'BULK INSERT dbo.' + @tbl + N' FROM ''' + @path + @f +
               N''' WITH (FORMAT=''CSV'', FIRSTROW=2, CODEPAGE=''65001'', TABLOCK);';
    EXEC (@sql);
    FETCH NEXT FROM c INTO @tbl, @f;
END
CLOSE c; DEALLOCATE c;
GO
SELECT 'Patients' AS TableName, COUNT(*) AS [RowCount] FROM dbo.Patients
UNION ALL SELECT 'Appointments', COUNT(*) FROM dbo.Appointments
UNION ALL SELECT 'CaseNotes', COUNT(*) FROM dbo.CaseNotes;
GO