USE KrediTakipFinal;
-- DML 1: Sağlayıcı kimliği ada göre bulunarak yeni servis eklenir (INSERT ... SELECT)
INSERT INTO dbo.ApiServices (ProviderId, Name, UnitName, CreditPerUnit)
SELECT ProviderId, N'Görsel analiz', N'görsel', 1.2000
FROM   dbo.ApiProviders
WHERE  Name = N'Nimbus AI';

SELECT s.ServiceId, p.Name AS Saglayici, s.Name AS Servis, s.UnitName AS Birim,
       s.CreditPerUnit AS BirimKredi, s.IsActive
FROM   dbo.ApiServices s
JOIN   dbo.ApiProviders p ON p.ProviderId = s.ProviderId
WHERE  p.Name = N'Nimbus AI';
