USE KrediTakipFinal;
-- DML 3: Önceki dönemde reddedilen çağrısı olan ekiplerin açık dönem limitini %20 artırır
SELECT TeamId, TeamBudgetId, CreditLimit AS OncekiLimit
FROM   dbo.TeamBudgets WHERE ClosedAt IS NULL ORDER BY TeamId;

UPDATE b
SET    b.CreditLimit = b.CreditLimit * 1.20
FROM   dbo.TeamBudgets b
WHERE  b.ClosedAt IS NULL
  AND  b.TeamId IN (SELECT pb.TeamId
                    FROM   dbo.TeamBudgets pb
                    JOIN   dbo.UsageRecords u ON u.TeamBudgetId = pb.TeamBudgetId
                    WHERE  pb.ClosedAt IS NOT NULL AND u.Outcome = 'rejected');

SELECT TeamId, TeamBudgetId, CreditLimit AS YeniLimit
FROM   dbo.TeamBudgets WHERE ClosedAt IS NULL ORDER BY TeamId;
