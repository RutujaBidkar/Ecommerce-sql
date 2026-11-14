ALTER TABLE dbo.Patients ALTER COLUMN Phone
    ADD MASKED WITH (FUNCTION = 'partial(0, "XXXXXX", 4)');
ALTER TABLE dbo.Patients ALTER COLUMN Email
    ADD MASKED WITH (FUNCTION = 'email()');
ALTER TABLE dbo.Patients ALTER COLUMN DateOfBirth
    ADD MASKED WITH (FUNCTION = 'default()');

-- Clinicians need the real values
GRANT UNMASK TO role_clinician;
GO


EXECUTE AS USER = 'sara_reception';
SELECT TOP 5 PatientID, FirstName, Phone, Email, DateOfBirth FROM dbo.Patients;  -- masked
REVERT;

EXECUTE AS USER = 'dr_mehta';
SELECT TOP 5 PatientID, FirstName, Phone, Email, DateOfBirth FROM dbo.Patients;  -- real data
REVERT;