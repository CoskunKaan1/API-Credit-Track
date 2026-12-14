USE KrediTakipFinal;
-- DML 4: Simülasyon profillerindeki hata oranı, kayıtlarda gerçekleşen hata oranına eşitlenir
UPDATE p
SET    p.ErrorRate = g.GerceklesenOran
FROM   dbo.SimulationProfiles p
JOIN  (SELECT UserId,
              CAST(SUM(CASE WHEN Outcome = 'error' THEN 1 ELSE 0 END) * 1.0
                   / COUNT(*) AS DECIMAL(4,3)) AS GerceklesenOran
       FROM   dbo.UsageRecords
       WHERE  Outcome <> 'rejected'
       GROUP BY UserId) g ON g.UserId = p.UserId;

SELECT p.UserId, u.FullName AS Kullanici, p.Persona, p.ErrorRate AS YeniHataOrani
FROM   dbo.SimulationProfiles p
JOIN   dbo.Users u ON u.UserId = p.UserId
ORDER BY p.UserId;
