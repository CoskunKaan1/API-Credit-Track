USE KrediTakipFinal;
-- Sorgu 3: Hata oranı %1'in üzerinde olan kullanıcılar
SELECT  us.FullName                   AS Kullanici,
        t.Name                        AS Ekip,
        COUNT(*)                      AS CagriSayisi,
        COUNT(DISTINCT u.ServiceId)   AS FarkliServis,
        SUM(CASE WHEN u.Outcome = 'error' THEN 1 ELSE 0 END) AS HataliCagri,
        CAST(100.0 * SUM(CASE WHEN u.Outcome = 'error' THEN 1 ELSE 0 END)
             / COUNT(*) AS DECIMAL(5,2)) AS HataYuzdesi
FROM    dbo.UsageRecords u
JOIN    dbo.Users        us ON us.UserId = u.UserId
JOIN    dbo.Teams        t  ON t.TeamId  = us.TeamId
JOIN    dbo.ApiServices  s  ON s.ServiceId = u.ServiceId
WHERE   u.Outcome <> 'rejected'
GROUP BY us.FullName, t.Name
HAVING  100.0 * SUM(CASE WHEN u.Outcome = 'error' THEN 1 ELSE 0 END) / COUNT(*) > 1
ORDER BY HataYuzdesi DESC;
