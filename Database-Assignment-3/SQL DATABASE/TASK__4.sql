
SELECT TABLE_SCHEMA, TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_NAME LIKE '%Section%';


SELECT COLUMN_NAME, DATA_TYPE, IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'delivery' AND TABLE_NAME = 'Sections'
ORDER BY ORDINAL_POSITION;


INSERT INTO delivery.Sections
    (CourseId, TermId, SectionCode, Capacity, Location, CreatedAtUtc, DeliveryMode, Status)
SELECT
    CourseId,
    13,                 
    SectionCode,
    Capacity,
    Location,
    SYSUTCDATETIME(),
    DeliveryMode,
    Status
FROM delivery.Sections
WHERE TermId = 5;        

SELECT * FROM delivery.Sections
    WHERE TermId = 13
    ORDER BY CourseId, SectionCode;