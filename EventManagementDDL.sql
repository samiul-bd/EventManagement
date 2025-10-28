-- ==========================
--  DATABASE CREATION
-- ==========================

USE master;
GO

IF DB_ID('EventManagement') IS NOT NULL
    DROP DATABASE EventManagement;
GO

CREATE DATABASE EventManagement
ON (
    NAME = EventManagement_data,
    FILENAME = 'H:\IsDB\Projects\EventManagement\EventManagement_data.mdf',
    SIZE = 25MB,
    MAXSIZE = 100MB,
    FILEGROWTH = 5%
)
LOG ON (
    NAME = EventManagement_log,
    FILENAME = 'H:\IsDB\Projects\EventManagement\EventManagement_log.ldf',
    SIZE = 2MB,
    MAXSIZE = 10MB,
    FILEGROWTH = 1%
);
GO

USE EventManagement;
GO

-- ==========================
--  TABLE: Clients
-- ==========================

CREATE TABLE Clients (
    Id INT PRIMARY KEY IDENTITY(1,1),
    CompanyName VARCHAR(100) NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Phone VARCHAR(13) NOT NULL
);

-- ==========================
--  TABLE: EventTypes
-- ==========================

CREATE TABLE EventTypes (
    Id INT PRIMARY KEY IDENTITY(1,1),
    TypeName VARCHAR(100) NOT NULL
);

-- ==========================
--  TABLE: Venue
-- ==========================

CREATE TABLE Venue (
    VenueId INT PRIMARY KEY IDENTITY(1,1),
    [Address] VARCHAR(100) NOT NULL,
    Capacity INT NOT NULL,
    ContactPerson VARCHAR(50) NOT NULL,
    ContactPhone VARCHAR(13) NOT NULL
);

-- ==========================
--  TABLE: Events
-- ==========================

CREATE TABLE Events (
    Id INT PRIMARY KEY IDENTITY(1,1),
    EventName VARCHAR(50) NOT NULL,
    ClientId INT NOT NULL,
    EventTypeId INT NULL,
    VenueId INT NULL,
    EventDate DATE NULL,
    StartTime TIME NULL,
    EndTime TIME NULL,
    FOREIGN KEY (ClientId) REFERENCES Clients(Id) ON DELETE CASCADE,
    FOREIGN KEY (EventTypeId) REFERENCES EventTypes(Id) ON DELETE SET NULL,
    FOREIGN KEY (VenueId) REFERENCES Venue(VenueId)
);

-- ==========================
--  TABLE: Employees
-- ==========================

CREATE TABLE Employees (
    Id INT PRIMARY KEY IDENTITY(1,1),
    EmployeeFName VARCHAR(50) NOT NULL,
    EmployeeLName VARCHAR(50) NOT NULL,
    PhoneNumber VARCHAR(15) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    [Address] VARCHAR(100) NOT NULL,
    Designation VARCHAR(100) NOT NULL
);

-- ==========================
--  TABLE: Salaries
-- ==========================

CREATE TABLE Salaries (
    Id INT PRIMARY KEY IDENTITY(1,1),
    EmployeeId INT NOT NULL,
    Amount MONEY NOT NULL,
    PaymentDate DATE NOT NULL,
    PaymentMethod VARCHAR(50) NOT NULL,
    FOREIGN KEY (EmployeeId) REFERENCES Employees(Id) ON DELETE CASCADE
);

-- ==========================
--  TABLE: Budget
-- ==========================

CREATE TABLE Budget (
    Id INT PRIMARY KEY IDENTITY(1,1),
    EventId INT NOT NULL,
    ItemName VARCHAR(100),
    Category VARCHAR(50),
    EstimatedCost DECIMAL(10,2),
    ActualCost DECIMAL(10,2),
    PaymentDate DATE,
    Notes TEXT,
    FOREIGN KEY (EventId) REFERENCES Events(Id) ON DELETE CASCADE
);

-- ==========================
--  TABLE: Attendees
-- ==========================

CREATE TABLE Attendees (
    Id INT PRIMARY KEY IDENTITY(1,1),
    EventId INT NOT NULL,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(20),
    FOREIGN KEY (EventId) REFERENCES Events(Id) ON DELETE CASCADE
);

-- ==========================
--  OPTIONAL INDEXES
-- ==========================
CREATE INDEX IDX_Clients_Email ON Clients(Email);
CREATE INDEX IDX_Events_Date ON Events(EventDate);
CREATE INDEX IDX_Attendees_EventId ON Attendees(EventId);
GO


