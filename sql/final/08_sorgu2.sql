USE KrediTakipFinal;
-- Sorgu 2: Ortalama yanıt süresi 100 ms'yi aşan servislerin performansı
SELECT  p.Name                        AS Saglayici,
        s.Name                        AS Servis,
        COUNT(*)                      AS CagriSayisi,
        AVG(u.LatencyMs)              AS OrtGecikmeMs,
        MIN(u.LatencyMs)              AS MinGecikmeMs,
        MAX(u.LatencyMs)              AS MaxGecikmeMs,
        SUM(CASE WHEN u.Outcome = 'error' THEN 1 ELSE 0 END) AS HataliCagri
FROM    dbo.UsageRecords u
JOIN    dbo.ApiServices  s ON s.ServiceId  = u.ServiceId
JOIN    dbo.ApiProviders p ON p.ProviderId = s.ProviderId
WHERE   u.Outcome <> 'rejected'
GROUP BY p.Name, s.Name
HAVING  AVG(u.LatencyMs) > 100
ORDER BY OrtGecikmeMs DESC;
