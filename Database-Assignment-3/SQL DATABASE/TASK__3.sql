
CREATE SEQUENCE finance.InvoiceNumberSeq
    AS INT
    START WITH 1
    INCREMENT BY 1
    NO CYCLE;

SELECT CONCAT('LAB-INV-', YEAR(SYSUTCDATETIME()), '-',
              FORMAT(NEXT VALUE FOR finance.InvoiceNumberSeq, '000000')) AS TestNumber;      --EX

SELECT Status,
       COUNT(*) AS Cnt,
       SUM(CASE WHEN IssuedAtUtc IS NULL THEN 1 ELSE 0 END) AS NoIssueDate,
       SUM(CASE WHEN DueAtUtc IS NULL THEN 1 ELSE 0 END) AS NoDueDate,
       SUM(CASE WHEN TotalAmount = 0 THEN 1 ELSE 0 END) AS ZeroTotal
FROM finance.Invoices
GROUP BY Status;

DECLARE @StudentId BIGINT;
DECLARE @InvNo VARCHAR(50);

SELECT TOP 1 @StudentId = Id FROM [identity].StudentProfiles ORDER BY Id;

SET @InvNo = CONCAT('LAB-INV-', YEAR(SYSUTCDATETIME()), '-',
                    FORMAT(NEXT VALUE FOR finance.InvoiceNumberSeq, '000000'));

INSERT INTO finance.Invoices
    (InvoiceNumber, StudentId, TermId, CurrencyCode, IssuedAtUtc, DueAtUtc,
     TotalAmount, PaidAmount, CreatedAtUtc, Status)
VALUES
    (@InvNo, @StudentId, 5, 'EGP', SYSUTCDATETIME(), DATEADD(DAY, 30, SYSUTCDATETIME()),
     4500, 0, SYSUTCDATETIME(), 1);

SELECT * FROM finance.Invoices WHERE InvoiceNumber = @InvNo;
