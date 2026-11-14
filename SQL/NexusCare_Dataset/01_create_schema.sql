-- NexusCare sample database (SQL Server). Run in SSMS.
CREATE DATABASE NexusCare;
GO
USE NexusCare;
GO
CREATE TABLE dbo.Locations (
    LocationID INT PRIMARY KEY,
    LocationName NVARCHAR(100) NOT NULL,
    LocationType NVARCHAR(50) NOT NULL,
    City NVARCHAR(50) NOT NULL
);
CREATE TABLE dbo.Staff (
    StaffID INT PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Role NVARCHAR(50) NOT NULL,
    LocationID INT NOT NULL REFERENCES dbo.Locations(LocationID),
    Email NVARCHAR(100),
    HireDate DATE,
    IsActive BIT NOT NULL
);
CREATE TABLE dbo.Patients (
    PatientID INT PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Gender CHAR(1),
    DateOfBirth DATE,
    Phone VARCHAR(20),
    Email NVARCHAR(100),
    City NVARCHAR(50),
    LocationID INT NOT NULL REFERENCES dbo.Locations(LocationID),
    RegisteredDate DATE,
    IsActive BIT NOT NULL
);
CREATE TABLE dbo.Appointments (
    AppointmentID INT PRIMARY KEY,
    PatientID INT NOT NULL REFERENCES dbo.Patients(PatientID),
    StaffID INT NOT NULL REFERENCES dbo.Staff(StaffID),
    LocationID INT NOT NULL REFERENCES dbo.Locations(LocationID),
    AppointmentDateTime DATETIME2 NOT NULL,
    AppointmentType NVARCHAR(50),
    Status NVARCHAR(20),
    DurationMinutes INT
);
CREATE TABLE dbo.CaseNotes (
    NoteID INT PRIMARY KEY,
    AppointmentID INT NOT NULL REFERENCES dbo.Appointments(AppointmentID),
    PatientID INT NOT NULL REFERENCES dbo.Patients(PatientID),
    StaffID INT NOT NULL REFERENCES dbo.Staff(StaffID),
    NoteText NVARCHAR(500),
    NoteDate DATE
);
GO
