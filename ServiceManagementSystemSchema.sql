Create Database ServiceManagementSystem;
use ServiceManagementSystem

/* ============================================================
   gxSiteManagementSystem - Initial Schema (Option C)
   Source: gxSiteManagementSystemTables.xlsx (Sheet1)
   ============================================================ */

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

/* ============================================================
   1) Lookup Tables
   ============================================================ */

IF OBJECT_ID(N'dbo.Jurisdiction', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Jurisdiction
    (
        id         INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Jurisdiction PRIMARY KEY,
        name       NVARCHAR(200) NOT NULL,
        shortname  NVARCHAR(50)  NULL
    );
END
GO

IF OBJECT_ID(N'dbo.SiteType', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.SiteType
    (
        id    INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_SiteType PRIMARY KEY,
        name  NVARCHAR(200) NOT NULL
    );
END
GO

IF OBJECT_ID(N'dbo.SiteOwner', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.SiteOwner
    (
        id    INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_SiteOwner PRIMARY KEY,
        name  NVARCHAR(200) NOT NULL
        -- Note: description says could be DOT/DPS/etc; if needed add OwnerType later.
    );
END
GO

IF OBJECT_ID(N'dbo.Role', N'U') IS NULL
BEGIN
CREATE TABLE dbo.Role
    (
        id              INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Role PRIMARY KEY, 
        name            NVARCHAR(300) NOT NULL,
        description     NVARCHAR(500) NOT NULL
    );

END
GO

/* ============================================================
   2) Core Tables
   ============================================================ */
   
IF OBJECT_ID(N'dbo.Employee', N'U') IS NULL
BEGIN
CREATE TABLE dbo.Employee
    (
        id              INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Employee PRIMARY KEY,        
        email            NVARCHAR(300) NOT NULL,
        firstname            NVARCHAR(300) NOT NULL,
        lastname            NVARCHAR(300) NOT NULL,
        [disable]       bit not null,
        roleId      INT NOT NULL,
        createdTime     DATETIME2(0) NULL        
    );
END
GO

IF OBJECT_ID(N'dbo.Site', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Site
    (
        id              INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Site PRIMARY KEY,
        name            NVARCHAR(200) NOT NULL,

        jurisdictionId  INT NOT NULL,
        siteTypeId      INT NOT NULL,
        siteOwnerId     INT NOT NULL,

        createdTime     DATETIME2(0) NULL,
        gpsCoordinates  NVARCHAR(100) NULL
    );
END
GO

IF OBJECT_ID(N'dbo.SiteProjects', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.SiteProjects
    (
        id                     INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_SiteProjects PRIMARY KEY,
        siteId                 INT NOT NULL,

        projectCode            NVARCHAR(50)  NULL,
        projectName            NVARCHAR(200) NULL,

        serviceHandoffDate     DATE NULL,

        warrantyDocument       NVARCHAR(500) NULL,
        warrantyStartDate      DATE NULL,
        warrantyEndDate        DATE NULL,

        pmInterval             INT NULL,               -- months (assumption)
        pmSummaryReports       BIT NULL,
        annualServiceReport    BIT NULL,
        quarterlySummaryReport NVARCHAR(200) NULL,     -- “maybe specify a short note”
        trainingReport         BIT NULL,
        trainingFrequency      NVARCHAR(50) NULL,      -- yearly/quarterly/etc

        calibrationRequired    BIT NULL,
        calibrationFrequency   NVARCHAR(50) NULL,      -- once/twice a year/etc
        calibrationType        NVARCHAR(100) NULL,     -- hired truck / live traffic

        comments               NVARCHAR(MAX) NULL
    );
END
GO

IF OBJECT_ID(N'dbo.SiteContract', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.SiteContract
    (
        id               INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_SiteContract PRIMARY KEY,
        siteProjectId    INT NOT NULL,

        contractStartDate DATE NULL,
        contractEndDate   DATE NULL,

        sharePointLink    NVARCHAR(1000) NULL,
        note              NVARCHAR(MAX) NULL
    );
END
GO

IF OBJECT_ID(N'dbo.SiteSLANotes', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.SiteSLANotes
    (
        id      INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_SiteSLANotes PRIMARY KEY,
        slaNote NVARCHAR(MAX) NULL,
        siteId  INT NOT NULL
    );
END
GO

IF OBJECT_ID(N'dbo.SitePMSchedule', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.SitePMSchedule
    (
        id           INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_SitePMSchedule PRIMARY KEY,
        siteId       INT NOT NULL,
        firstPMMonth  TINYINT NULL,       -- 1..12
        secondPMMonth TINYINT NULL,       -- 1..12
        year         SMALLINT NOT NULL
    );

    -- Basic check constraints for month range if desired
    ALTER TABLE dbo.SitePMSchedule WITH CHECK
        ADD CONSTRAINT CK_SitePMSchedule_FirstPMMonth
        CHECK (firstPMMonth IS NULL OR (firstPMMonth BETWEEN 1 AND 12));

    ALTER TABLE dbo.SitePMSchedule WITH CHECK
        ADD CONSTRAINT CK_SitePMSchedule_SecondPMMonth
        CHECK (secondPMMonth IS NULL OR (secondPMMonth BETWEEN 1 AND 12));
END
GO

IF OBJECT_ID(N'dbo.SitePMEvent', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.SitePMEvent
    (
        id             INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_SitePMEvent PRIMARY KEY,
        siteId         INT NOT NULL,
        pmDate         DATE NULL,
        pmCompleted    BIT NULL,
        reasonPMMissed NVARCHAR(500) NULL
    );
END
GO

/* ============================================================
   3) Foreign Keys (added after table creation)
   ============================================================ */
-- Employee -> Role
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FK_Employee_Role')
BEGIN
    ALTER TABLE dbo.Employee
    ADD CONSTRAINT FK_Employee_Role
        FOREIGN KEY (roleId) REFERENCES dbo.Role(id);
END
GO

-- Site -> Lookups
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FK_Site_Jurisdiction')
BEGIN
    ALTER TABLE dbo.Site
    ADD CONSTRAINT FK_Site_Jurisdiction
        FOREIGN KEY (jurisdictionId) REFERENCES dbo.Jurisdiction(id);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FK_Site_SiteType')
BEGIN
    ALTER TABLE dbo.Site
    ADD CONSTRAINT FK_Site_SiteType
        FOREIGN KEY (siteTypeId) REFERENCES dbo.SiteType(id);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FK_Site_SiteOwner')
BEGIN
    ALTER TABLE dbo.Site
    ADD CONSTRAINT FK_Site_SiteOwner
        FOREIGN KEY (siteOwnerId) REFERENCES dbo.SiteOwner(id);
END
GO

-- SiteProjects -> Site
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FK_SiteProjects_Site')
BEGIN
    ALTER TABLE dbo.SiteProjects
    ADD CONSTRAINT FK_SiteProjects_Site
        FOREIGN KEY (siteId) REFERENCES dbo.Site(id);
END
GO

-- SiteContract -> SiteProjects
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FK_SiteContract_SiteProjects')
BEGIN
    ALTER TABLE dbo.SiteContract
    ADD CONSTRAINT FK_SiteContract_SiteProjects
        FOREIGN KEY (siteProjectId) REFERENCES dbo.SiteProjects(id);
END
GO

-- SiteSLANotes -> Site
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FK_SiteSLANotes_Site')
BEGIN
    ALTER TABLE dbo.SiteSLANotes
    ADD CONSTRAINT FK_SiteSLANotes_Site
        FOREIGN KEY (siteId) REFERENCES dbo.Site(id);
END
GO

-- SitePMSchedule -> Site
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FK_SitePMSchedule_Site')
BEGIN
    ALTER TABLE dbo.SitePMSchedule
    ADD CONSTRAINT FK_SitePMSchedule_Site
        FOREIGN KEY (siteId) REFERENCES dbo.Site(id);
END
GO

-- SitePMEvent -> Site
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FK_SitePMEvent_Site')
BEGIN
    ALTER TABLE dbo.SitePMEvent
    ADD CONSTRAINT FK_SitePMEvent_Site
        FOREIGN KEY (siteId) REFERENCES dbo.Site(id);
END
GO

/* ============================================================
   4) Suggested Indexes (common access patterns)
   ============================================================ */

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_Site_JurisdictionId' AND object_id = OBJECT_ID(N'dbo.Site'))
    CREATE INDEX IX_Site_JurisdictionId ON dbo.Site(jurisdictionId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_Site_SiteTypeId' AND object_id = OBJECT_ID(N'dbo.Site'))
    CREATE INDEX IX_Site_SiteTypeId ON dbo.Site(siteTypeId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_Site_SiteOwnerId' AND object_id = OBJECT_ID(N'dbo.Site'))
    CREATE INDEX IX_Site_SiteOwnerId ON dbo.Site(siteOwnerId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_SiteProjects_SiteId' AND object_id = OBJECT_ID(N'dbo.SiteProjects'))
    CREATE INDEX IX_SiteProjects_SiteId ON dbo.SiteProjects(siteId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_SiteContract_SiteProjectId' AND object_id = OBJECT_ID(N'dbo.SiteContract'))
    CREATE INDEX IX_SiteContract_SiteProjectId ON dbo.SiteContract(siteProjectId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_SitePMSchedule_SiteId_Year' AND object_id = OBJECT_ID(N'dbo.SitePMSchedule'))
    CREATE INDEX IX_SitePMSchedule_SiteId_Year ON dbo.SitePMSchedule(siteId, year);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_SitePMEvent_SiteId_PmDate' AND object_id = OBJECT_ID(N'dbo.SitePMEvent'))
    CREATE INDEX IX_SitePMEvent_SiteId_PmDate ON dbo.SitePMEvent(siteId, pmDate);
GO
