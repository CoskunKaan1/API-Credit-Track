USE KrediTakipFinal;
-- DML 2: Yeni servise, Ürün Geliştirme departmanındaki bütün ekipler için erişim izni verilir
INSERT INTO dbo.TeamServiceAccess (TeamId, ServiceId)
SELECT t.TeamId, s.ServiceId
FROM   dbo.Teams t
JOIN   dbo.Departments d ON d.DepartmentId = t.DepartmentId
CROSS JOIN dbo.ApiServices s
WHERE  d.Name = N'Ürün Geliştirme'
  AND  s.Name = N'Görsel analiz'
  AND  NOT EXISTS (SELECT 1 FROM dbo.TeamServiceAccess a
                   WHERE a.TeamId = t.TeamId AND a.ServiceId = s.ServiceId);

SELECT d.Name AS Departman, t.Name AS Ekip, s.Name AS Servis, a.GrantedAt AS IzinTarihi
FROM   dbo.TeamServiceAccess a
JOIN   dbo.Teams t       ON t.TeamId = a.TeamId
JOIN   dbo.Departments d ON d.DepartmentId = t.DepartmentId
JOIN   dbo.ApiServices s ON s.ServiceId = a.ServiceId
WHERE  s.Name = N'Görsel analiz';
