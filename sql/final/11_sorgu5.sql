USE KrediTakipFinal;
-- Sorgu 5: Kullanıcı rolü ve sağlayıcı türüne göre tüketim (100'den fazla çağrı)
SELECT  us.Role                       AS Rol,
        p.Kind                        AS SaglayiciTuru,
        COUNT(DISTINCT us.UserId)     AS KullaniciSayisi,
        COUNT(*)                      AS CagriSayisi,
        SUM(u.Units)                  AS ToplamBirim,
        SUM(u.CreditsCharged)         AS ToplamKredi
FROM    dbo.UsageRecords u
JOIN    dbo.Users        us ON us.UserId    = u.UserId
JOIN    dbo.ApiServices  s  ON s.ServiceId  = u.ServiceId
JOIN    dbo.ApiProviders p  ON p.ProviderId = s.ProviderId
WHERE   u.Outcome = 'ok'
GROUP BY us.Role, p.Kind
HAVING  COUNT(*) > 100
ORDER BY ToplamKredi DESC;
