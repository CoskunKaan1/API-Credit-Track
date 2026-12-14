USE KrediTakipFinal;
-- Sorgu 4: Kapanmış dönemlerden limite dayanıp çağrısı reddedilenler
SELECT  t.Name                        AS Ekip,
        d.Name                        AS Departman,
        b.TeamBudgetId                AS Donem,
        b.CreditLimit                 AS Limit,
        SUM(u.CreditsCharged)         AS Harcanan,
        SUM(CASE WHEN u.Outcome = 'rejected' THEN 1 ELSE 0 END) AS Reddedilen,
        MIN(CASE WHEN u.Outcome = 'rejected' THEN u.CreatedAt END) AS IlkRet
FROM    dbo.TeamBudgets  b
JOIN    dbo.Teams        t ON t.TeamId       = b.TeamId
JOIN    dbo.Departments  d ON d.DepartmentId = t.DepartmentId
JOIN    dbo.UsageRecords u ON u.TeamBudgetId = b.TeamBudgetId
WHERE   b.ClosedAt IS NOT NULL
GROUP BY t.Name, d.Name, b.TeamBudgetId, b.CreditLimit
HAVING  SUM(CASE WHEN u.Outcome = 'rejected' THEN 1 ELSE 0 END) > 0
ORDER BY Reddedilen DESC;
