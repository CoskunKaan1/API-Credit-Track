USE KrediTakipFinal;
-- DML 5: Aynı ekip için aynı başlıkla tekrar yazılmış bildirimler silinir, ilk kayıt kalır
SELECT NotificationId, TeamId, Severity, Title FROM dbo.Notifications;

DELETE n
FROM   dbo.Notifications n
WHERE  EXISTS (SELECT 1 FROM dbo.Notifications e
               WHERE  e.TeamId = n.TeamId
                 AND  e.Title  = n.Title
                 AND  e.NotificationId < n.NotificationId);

SELECT NotificationId, TeamId, Severity, Title FROM dbo.Notifications;
