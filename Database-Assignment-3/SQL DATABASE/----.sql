SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'finance'
  AND TABLE_NAME = 'Invoices'
ORDER BY ORDINAL_POSITION;



SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'identity'
  AND TABLE_NAME = 'StudentProfiles'
ORDER BY ORDINAL_POSITION;

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'identity'
  AND TABLE_NAME = 'Users'
ORDER BY ORDINAL_POSITION;

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'identity'
  AND TABLE_NAME = 'Users'
ORDER BY ORDINAL_POSITION;

SELECT TOP (10)
    Id,
    InvoiceNumber,
    StudentId,
    DueAtUtc,
    TotalAmount,
    PaidAmount
FROM finance.Invoices
ORDER BY DueAtUtc;

SELECT
    Id,
    InvoiceNumber,
    StudentId,
    DueAtUtc,
    TotalAmount,
    PaidAmount,
    TotalAmount - PaidAmount AS Remaining
FROM finance.Invoices
WHERE DueAtUtc < SYSUTCDATETIME()
  AND PaidAmount < TotalAmount
ORDER BY DueAtUtc;


SELECT TOP 10
    Id,
    InvoiceNumber,
    DueAtUtc,
    TotalAmount,
    PaidAmount
FROM finance.Invoices
WHERE DueAtUtc < GETUTCDATE()
ORDER BY DueAtUtc;

SELECT TOP 10
    InvoiceNumber,
    TotalAmount - PaidAmount AS Remaining,
    DATEDIFF(DAY, DueAtUtc, GETUTCDATE()) AS DaysLate
FROM finance.Invoices
WHERE DueAtUtc < GETUTCDATE()
  AND PaidAmount < TotalAmount
ORDER BY DaysLate DESC;

SELECT TOP 5
    i.InvoiceNumber,
    (
        SELECT CONCAT(u.FirstName, ' ', u.LastName)
        FROM [identity].Users u
        WHERE u.Id = (
            SELECT sp.UserId
            FROM [identity].StudentProfiles sp
            WHERE sp.Id = i.StudentId
        )
    ) AS StudentName
FROM finance.Invoices i
WHERE i.DueAtUtc < GETUTCDATE()
  AND i.PaidAmount < i.TotalAmount
ORDER BY i.DueAtUtc;