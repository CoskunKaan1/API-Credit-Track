USE KrediTakipFinal;
-- Web Platform ekibinin (TeamId = 2) açık dönemi kapatılır ve aynı limitle yeni dönem açılır
EXEC dbo.sp_ResetTeamBudget @TeamId = 2, @Reason = N'Final raporu: dönem sonu sıfırlama';

SELECT TeamBudgetId, TeamId, CreditLimit, WarnPercent, StartedAt, ClosedAt, CloseReason
FROM   dbo.TeamBudgets
WHERE  TeamId = 2
ORDER BY TeamBudgetId;

-- Açık dönemi olmayan bir ekip için yordam hata verir
EXEC dbo.sp_ResetTeamBudget @TeamId = 99, @Reason = N'Deneme';
