


CREATE TABLE dbo.PassMarkHistory
(
    Id           INT IDENTITY(1,1) PRIMARY KEY,
    CourseId     INT           NOT NULL,
    CourseCode   VARCHAR(50)   NOT NULL,
    OldPassMark  DECIMAL(5,2)  NOT NULL,
    NewPassMark  DECIMAL(5,2)  NOT NULL,
    ChangedAtUtc DATETIME2     NOT NULL DEFAULT SYSUTCDATETIME(),
    ChangedBy    NVARCHAR(128) NOT NULL DEFAULT ORIGINAL_LOGIN()
);


DECLARE @DeptId INT;
SELECT @DeptId = Id FROM academic.Departments WHERE Code = 'DSAI';

UPDATE academic.Courses
SET PassingScore = 70
OUTPUT inserted.Id,
       inserted.Code,
       deleted.PassingScore,     
       inserted.PassingScore    
INTO dbo.PassMarkHistory (CourseId, CourseCode, OldPassMark, NewPassMark)
WHERE DepartmentId = @DeptId
  AND PassingScore <> 70;

SELECT * FROM dbo.PassMarkHistory;


CREATE TABLE dbo.AnnouncementsArchive
(
    Id              BIGINT         NOT NULL PRIMARY KEY,
    SectionId       BIGINT         NULL,
    Title           NVARCHAR(500)  NOT NULL,
    Body            NVARCHAR(MAX)  NOT NULL,
    PublishedAtUtc  DATETIME2      NULL,
    ExpiresAtUtc    DATETIME2      NULL,
    CreatedByUserId BIGINT         NOT NULL,
    CreatedAtUtc    DATETIME2      NOT NULL,
    UpdatedAtUtc    DATETIME2      NOT NULL,
    Status          TINYINT        NOT NULL,
    ArchivedAtUtc   DATETIME2      NOT NULL DEFAULT SYSUTCDATETIME()
);




