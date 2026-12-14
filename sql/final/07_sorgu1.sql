USE KrediTakipFinal;
-- Sorgu 1: Departman ve sağlayıcı bazında toplam harcama (en az 100 kredi)
SELECT  d.Name                        AS Departman,
        p.Name                        AS Saglayici,
        COUNT(*)                      AS CagriSayisi,
        SUM(u.CreditsCharged)         AS ToplamKredi,
        CAST(AVG(u.CreditsCharged) AS DECIMAL(10,4)) AS OrtalamaKredi
FROM    dbo.UsageRecords u
JOIN    dbo.TeamBudgets  b ON b.TeamBudgetId = u.TeamBudgetId
JOIN    dbo.Teams        t ON t.TeamId       = b.TeamId
JOIN    dbo.Departments  d ON d.DepartmentId = t.DepartmentId
JOIN    dbo.ApiServices  s ON s.ServiceId    = u.ServiceId
JOIN    dbo.ApiProviders p ON p.ProviderId   = s.ProviderId
WHERE   u.Outcome = 'ok'
GROUP BY d.Name, p.Name
HAVING  SUM(u.CreditsCharged) >= 100
ORDER BY d.Name, ToplamKredi DESC;
