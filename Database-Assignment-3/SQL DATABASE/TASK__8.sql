

DECLARE @DeptId INT;
SELECT @DeptId = Id FROM academic.Departments WHERE Code = 'DSAI';


SELECT Id, Code, Title, PassingScore
FROM academic.Courses
WHERE DepartmentId = @DeptId;

UPDATE academic.Courses
SET PassingScore = 65
WHERE DepartmentId = @DeptId;


SELECT Id, Code, Title, PassingScore
FROM academic.Courses
WHERE DepartmentId = @DeptId;



DECLARE @CompletedStatusId TINYINT = 3;  

UPDATE delivery.Enrollments
SET FinalGrade =
    CASE
        WHEN FinalScore >= 90 THEN 'A'
        WHEN FinalScore >= 80 THEN 'B'
        WHEN FinalScore >= 70 THEN 'C'
        WHEN FinalScore >= 60 THEN 'D'
        ELSE 'F'
    END
WHERE EnrollmentStatusId = @CompletedStatusId
  AND FinalScore IS NOT NULL;


SELECT Id, Code, Name, IsSystem FROM [identity].Roles WHERE Code = 'TA';

DELETE FROM [identity].Roles
WHERE Code = 'TA'
  AND IsSystem = 0;

SELECT @@ROWCOUNT AS RowsDeleted;  
SELECT Id, Code, Name FROM [identity].Roles WHERE Code = 'TA';


CREATE TABLE dbo.PaymentStaging
(
    Id        INT IDENTITY(1,1) PRIMARY KEY,
    InvoiceId BIGINT          NULL,
    Amount    DECIMAL(18,2)   NULL,
    PaidAtUtc DATETIME2       NULL,
    LoadedAt  DATETIME2       NULL 
);

INSERT INTO dbo.PaymentStaging (InvoiceId, Amount, PaidAtUtc)
VALUES
    (700005, 1500.00, '2026-11-27 10:00:00'),
    (700005, 1000.00, '2026-11-27 11:30:00'),
    (700005, 2000.00, '2026-11-27 14:15:00');

SELECT * FROM dbo.PaymentStaging;     

TRUNCATE TABLE dbo.PaymentStaging;

SELECT COUNT(*) AS RowsAfterTruncate FROM dbo.PaymentStaging;   