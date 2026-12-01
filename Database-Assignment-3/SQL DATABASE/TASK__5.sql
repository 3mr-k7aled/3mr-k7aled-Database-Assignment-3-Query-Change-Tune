
SELECT
    Code [Course Code],
    Title [Course Title],
    CreditHours [Credit Hours]
FROM academic.Courses
ORDER BY CreditHours DESC, Title ;

SELECT TOP (5) *
FROM [identity].StudentProfiles
ORDER BY NEWID() DESC;

SELECT Id, Email, DATALENGTH(Email) AS ByteLength
FROM [identity].Users
WHERE Email LIKE N' %'
   OR Email LIKE N'% ';

SELECT Id, Email
FROM [identity].Users
WHERE Email COLLATE Latin1_General_BIN2 <> LOWER(Email) COLLATE Latin1_General_BIN2;



SELECT DISTINCT
    SUBSTRING(Email, CHARINDEX(N'@', Email) + 1, 320) AS Provider
FROM [identity].Users
WHERE Email LIKE N'%@%'
ORDER BY Provider;

SELECT Id, FirstName, LastName, Email, LastLoginAtUtc
FROM [identity].Users
ORDER BY
    CASE WHEN LastLoginAtUtc IS NULL THEN 1 ELSE 0 END,
    LastLoginAtUtc;

   
SELECT Id, InvoiceId, Amount, PaidAtUtc
FROM finance.Payments
WHERE PaidAtUtc >= '2026-10-01'
  AND PaidAtUtc <  '2026-11-01'
ORDER BY PaidAtUtc;


SELECT Id, InvoiceId, Amount, PaidAtUtc,
    PaidAtUtc AT TIME ZONE 'UTC' AT TIME ZONE 'Egypt Standard Time' AS PaidAtCairo
FROM finance.Payments
WHERE DATEPART(HOUR, PaidAtUtc AT TIME ZONE 'UTC' AT TIME ZONE 'Egypt Standard Time') < 5
ORDER BY PaidAtUtc;


SELECT Id, SectionId, SessionDate, StartsAtUtc, EndsAtUtc, Topic
FROM attendance.AttendanceSessions
WHERE DATEDIFF(DAY, '1900-01-05', SessionDate) % 7 = 0
ORDER BY SessionDate;

SELECT Id, PhoneNumber
FROM [identity].Users
WHERE PhoneNumber LIKE N'01[0125][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]';


SELECT
    InvoiceNumber,
    RIGHT(InvoiceNumber, CHARINDEX(N'-', REVERSE(InvoiceNumber)) - 1) AS LastPart
FROM finance.Invoices
WHERE InvoiceNumber LIKE N'%-%';


SELECT
    Id,
    Title,
    CASE
        WHEN EstimatedMinutes IS NULL THEN N'Not set'
        WHEN EstimatedMinutes < 60    THEN CONCAT(EstimatedMinutes, N' min')
    END AS LessonLength
FROM content.Lessons;


SELECT Id, Title, Body
FROM communication.Announcements
WHERE Title LIKE N'%[0-9][%]%'
   OR Body  LIKE N'%[0-9][%]%';

   
SELECT TOP (5) WITH TIES
    Id, InvoiceNumber, TotalAmount
FROM finance.Invoices
ORDER BY TotalAmount DESC;


SELECT TOP (10) PERCENT WITH TIES
    Id, InvoiceId, Amount, PaidAtUtc
FROM finance.Payments
ORDER BY Amount DESC;


SELECT Id, CourseId, TermId, SectionCode, Capacity, Location
FROM delivery.Sections
WHERE Location <> N'Hall A'
   OR Location IS NULL;

   
SELECT Id, FirstName, LastName, Email, CreatedAtUtc
FROM [identity].Users
ORDER BY CreatedAtUtc DESC, Id DESC
OFFSET 40 ROWS FETCH NEXT 20 ROWS ONLY;


DECLARE @LastId BIGINT = 1000;   
SELECT TOP (50) *
FROM operations.AuditLogs
WHERE Id > @LastId
ORDER BY Id;


SELECT TOP (10) Id, InvoiceId, Amount, PaidAtUtc
FROM finance.Payments
ORDER BY PaidAtUtc DESC, Id DESC;






