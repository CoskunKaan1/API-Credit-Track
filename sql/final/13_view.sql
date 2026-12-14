USE KrediTakipFinal;
-- Görünüm üzerinden ekiplerin açık dönem durumu
SELECT  TeamName                          AS Ekip,
        DepartmentName                    AS Departman,
        CreditLimit                       AS Limit,
        Spent                             AS Harcanan,
        CreditLimit - Spent               AS Kalan,
        Calls                             AS Cagri,
        CASE WHEN Spent >= CreditLimit                     THEN N'Limit doldu'
             WHEN Spent * 100 >= CreditLimit * WarnPercent THEN N'Uyarı eşiğinde'
             ELSE N'Normal' END           AS Durum
FROM    dbo.vw_TeamBudgetStatus
ORDER BY Spent / CreditLimit DESC;
