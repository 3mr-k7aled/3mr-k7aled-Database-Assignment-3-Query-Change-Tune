
INSERT INTO academic.Departments (Code, Name, IsActive, CreatedAtUtc, IsDeleted)
VALUES ('DSAI', N'Data Science & Artificial Intelligence', 1, SYSUTCDATETIME(), 0);

SELECT * FROM academic.Departments WHERE Code = 'DSAI';



DECLARE @DeptId INT;
SELECT @DeptId = Id FROM academic.Departments WHERE Code = 'DSAI';

INSERT INTO academic.Courses
    (DepartmentId, Code, Title, CreditHours, PassingScore, IsActive, CreatedAtUtc, Price)
VALUES
    (@DeptId, 'DSAI-101', N'Introduction to Data Analysis', 3, 60, 1, SYSUTCDATETIME(), 0);

SELECT * FROM academic.Courses WHERE Code = 'DSAI-101';


SELECT TOP 10 Id, AcademicYear, TermCode, Name, StartDate, EndDate,
       RegistrationStartDate, RegistrationEndDate, Status
FROM delivery.AcademicTerms
ORDER BY Id DESC;


INSERT INTO delivery.AcademicTerms
    (AcademicYear, TermCode, Name, StartDate, EndDate,
     RegistrationStartDate, RegistrationEndDate, Status)
VALUES
    (2027, 'SUMMER', N'Summer 2027', '2027-06-15', '2027-08-31',
     '2027-05-01', '2027-06-10', 1);

SELECT * FROM delivery.AcademicTerms WHERE Name = N'Summer 2027';

SELECT Status,
       COUNT(*) AS Cnt,
       SUM(CASE WHEN PublishedAtUtc IS NULL THEN 1 ELSE 0 END) AS NoPublishDate,
       SUM(CASE WHEN ExpiresAtUtc < SYSUTCDATETIME() THEN 1 ELSE 0 END) AS Expired
FROM communication.Announcements
GROUP BY Status;


DECLARE @Status TINYINT = 2;

INSERT INTO communication.Announcements
    (SectionId, Title, Body, PublishedAtUtc, ExpiresAtUtc,
     CreatedByUserId, CreatedAtUtc, UpdatedAtUtc, Status)
VALUES
    (NULL, N'Summer 2027 Registration Opens',
     N'Registration for the Summer 2027 term opens on 1 May 2027.',
     SYSUTCDATETIME(), '2027-06-10',
     1, SYSUTCDATETIME(), SYSUTCDATETIME(), @Status);

SELECT TOP 1 * FROM communication.Announcements ORDER BY Id DESC;



INSERT INTO [identity].Roles (Code, Name, Description, IsSystem, IsDeleted)
VALUES ('TA', N'Teaching Assistant', N'Assists instructors with course delivery and student support', 0, 0);

SELECT * FROM [identity].Roles WHERE Code = 'TA';