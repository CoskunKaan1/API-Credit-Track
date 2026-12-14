USE KrediTakipFinal;
SET NOCOUNT ON;
SET XACT_ABORT ON;
-- Raporlama ekibi (TeamId = 4) için 50 sayfalık Belge OCR çağrısı ücretlendirilir.
-- Bütçe satırı kilitlenir, harcama hesaplanır; limit yetiyorsa 'ok', yetmiyorsa 'rejected' yazılır.
DECLARE @TeamId INT = 4, @UserId INT = 6, @ServiceId INT = 7, @Units INT = 50;
DECLARE @BudgetId INT, @Limit DECIMAL(14,2), @Spent DECIMAL(14,4), @Cost DECIMAL(14,4);

SELECT COUNT(*) AS OnceKayitSayisi FROM dbo.UsageRecords;

BEGIN TRY
    BEGIN TRANSACTION;

    SELECT @BudgetId = TeamBudgetId, @Limit = CreditLimit
    FROM   dbo.TeamBudgets WITH (UPDLOCK, HOLDLOCK)
    WHERE  TeamId = @TeamId AND ClosedAt IS NULL;

    SELECT @Spent = ISNULL(SUM(CreditsCharged), 0)
    FROM   dbo.UsageRecords WHERE TeamBudgetId = @BudgetId;

    SELECT @Cost = @Units * CreditPerUnit FROM dbo.ApiServices WHERE ServiceId = @ServiceId;

    INSERT INTO dbo.UsageRecords (TeamBudgetId, UserId, ServiceId, Units, CreditsCharged,
                                  StatusCode, LatencyMs, Outcome)
    VALUES (@BudgetId, @UserId, @ServiceId, @Units,
            CASE WHEN @Spent + @Cost <= @Limit THEN @Cost ELSE 0 END,
            CASE WHEN @Spent + @Cost <= @Limit THEN 200 ELSE 429 END, 35,
            CASE WHEN @Spent + @Cost <= @Limit THEN 'ok' ELSE 'rejected' END);

    -- Hatalı ikinci kayıt: Units = 0, CK_Usage_Units kısıtını ihlal eder
    INSERT INTO dbo.UsageRecords (TeamBudgetId, UserId, ServiceId, Units, CreditsCharged,
                                  StatusCode, LatencyMs, Outcome)
    VALUES (@BudgetId, @UserId, @ServiceId, 0, 0, 200, 35, 'ok');

    COMMIT TRANSACTION;
    SELECT N'COMMIT' AS Sonuc;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    SELECT N'ROLLBACK' AS Sonuc, ERROR_NUMBER() AS HataNo, ERROR_MESSAGE() AS Hata;
END CATCH;

SELECT COUNT(*) AS SonraKayitSayisi FROM dbo.UsageRecords;
