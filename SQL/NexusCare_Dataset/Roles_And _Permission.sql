USE NexusCare;
GO

-- 1. Roles (permissions are given to roles, not to people)
CREATE ROLE role_reception;
CREATE ROLE role_clinician;
CREATE ROLE role_analyst;

-- 2. Permissions (least privilege)
-- Reception: see patients and book appointments, but not case notes
GRANT SELECT ON dbo.Patients     TO role_reception;
GRANT SELECT, INSERT, UPDATE ON dbo.Appointments TO role_reception;
GRANT SELECT ON dbo.Locations    TO role_reception;
GRANT SELECT ON dbo.Staff        TO role_reception;

-- Clinician: full clinical view, can write case notes
GRANT SELECT ON dbo.Patients     TO role_clinician;
GRANT SELECT ON dbo.Appointments TO role_clinician;
GRANT SELECT, INSERT, UPDATE ON dbo.CaseNotes TO role_clinician;
GRANT SELECT ON dbo.Locations    TO role_clinician;
GRANT SELECT ON dbo.Staff        TO role_clinician;

-- Analyst: reports only, no patient identity, no notes
GRANT SELECT ON dbo.Appointments TO role_analyst;
GRANT SELECT ON dbo.Locations    TO role_analyst;
DENY  SELECT ON dbo.Patients     TO role_analyst;
DENY  SELECT ON dbo.CaseNotes    TO role_analyst;

-- 3. Users. WITHOUT LOGIN keeps this demo simple and safe on your laptop.
CREATE USER sara_reception  WITHOUT LOGIN;
CREATE USER dr_mehta        WITHOUT LOGIN;
CREATE USER ravi_analyst    WITHOUT LOGIN;

ALTER ROLE role_reception ADD MEMBER sara_reception;
ALTER ROLE role_clinician ADD MEMBER dr_mehta;
ALTER ROLE role_analyst   ADD MEMBER ravi_analyst;
GO


EXECUTE AS USER = 'ravi_analyst';
SELECT TOP 5 * FROM dbo.Appointments;   -- works
SELECT TOP 5 * FROM dbo.Patients;       -- fails: permission denied
REVERT;

EXECUTE AS USER = 'sara_reception';
SELECT TOP 5 * FROM dbo.Patients;       -- works
SELECT TOP 5 * FROM dbo.CaseNotes;      -- fails: no permission
REVERT;

--SELECT USER_NAME() AS CurrentUser;