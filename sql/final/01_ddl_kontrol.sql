USE KrediTakipFinal;
-- TeamBudgets ve UsageRecords tablolarının sütunları, tipleri ve varsayılan değerleri
SELECT  t.name  AS Tablo,
        c.name  AS Sutun,
        ty.name + CASE
            WHEN ty.name = 'decimal'
                THEN '(' + CAST(c.precision AS VARCHAR) + ',' + CAST(c.scale AS VARCHAR) + ')'
            WHEN ty.name = 'nvarchar' THEN '(' + CAST(c.max_length / 2 AS VARCHAR) + ')'
            WHEN ty.name = 'varchar'  THEN '(' + CAST(c.max_length AS VARCHAR) + ')'
            ELSE '' END AS VeriTipi,
        CASE WHEN c.is_nullable = 1 THEN 'NULL' ELSE 'NOT NULL' END AS Bosluk,
        CASE WHEN c.is_identity = 1 THEN 'IDENTITY' ELSE '' END AS Kimlik,
        ISNULL(dc.definition, '') AS Varsayilan
FROM    sys.tables t
JOIN    sys.columns c  ON c.object_id = t.object_id
JOIN    sys.types   ty ON ty.user_type_id = c.user_type_id
LEFT JOIN sys.default_constraints dc
        ON dc.parent_object_id = t.object_id AND dc.parent_column_id = c.column_id
WHERE   t.name IN (N'TeamBudgets', N'UsageRecords')
ORDER BY t.name, c.column_id;
