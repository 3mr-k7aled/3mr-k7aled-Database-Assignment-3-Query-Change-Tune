
CREATE TABLE #FinanceMeeting
(
    InvoiceNumber VARCHAR(50),
    StudentId     INT,     
    UserId        INT,     
    StudentName   NVARCHAR(200),
    InvoiceAmount DECIMAL(18,2),
    PaidAmount    DECIMAL(18,2),
    Remaining     DECIMAL(18,2),
    DaysLate      INT,
    DueAtUtc      DATETIME2
);


INSERT INTO #FinanceMeeting
    (InvoiceNumber, StudentId, InvoiceAmount, PaidAmount, Remaining, DaysLate, DueAtUtc)
SELECT
    InvoiceNumber,
    StudentId,
    TotalAmount,
    PaidAmount,
    TotalAmount - PaidAmount,
    DATEDIFF(DAY, DueAtUtc, SYSUTCDATETIME()),
    DueAtUtc
FROM finance.Invoices
WHERE DueAtUtc < SYSUTCDATETIME()
  AND PaidAmount < TotalAmount;

UPDATE #FinanceMeeting
SET UserId = (SELECT sp.UserId
              FROM [identity].StudentProfiles sp
              WHERE sp.Id = StudentId);

UPDATE #FinanceMeeting
SET StudentName = (SELECT CONCAT(u.FirstName, ' ', u.LastName)
                   FROM [identity].Users u
                   WHERE u.Id = UserId);

SELECT InvoiceNumber, StudentName, InvoiceAmount, PaidAmount, Remaining, DaysLate
FROM #FinanceMeeting;


ALTER TABLE #FinanceMeeting ADD Priority VARCHAR(10);
GO

UPDATE #FinanceMeeting
SET Priority =
    CASE
        WHEN DueAtUtc < DATEADD(MONTH, -2, SYSUTCDATETIME()) OR Remaining > 10000 THEN 'Urgent'
        WHEN DueAtUtc < DATEADD(MONTH, -1, SYSUTCDATETIME()) THEN 'Medium'
        ELSE 'Low'
    END;

SELECT InvoiceNumber, StudentName, Remaining, DaysLate, Priority
FROM #FinanceMeeting;


SELECT InvoiceNumber, StudentName, InvoiceAmount, PaidAmount, Remaining, DaysLate, Priority
FROM #FinanceMeeting
ORDER BY
    CASE Priority WHEN 'Urgent' THEN 1 WHEN 'Medium' THEN 2 ELSE 3 END,
    Remaining DESC;