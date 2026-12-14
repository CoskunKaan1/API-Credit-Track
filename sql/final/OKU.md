# Final raporu sorguları

Bu klasördeki betikler final raporundaki sorgulardır ve rapordaki sırayla SSMS'te çalıştırılmıştır.

Sorgular, uygulamanın veritabanının (ApiKrediTakip) kopyası olan **KrediTakipFinal**
veritabanında çalıştırılır; böylece INSERT, UPDATE ve DELETE örnekleri uygulamanın
kendi verisini değiştirmez. Kopyayı oluşturmak için:

1. `CREATE DATABASE KrediTakipFinal;`
2. `core/db/schema.sql` betiğini KrediTakipFinal üzerinde çalıştırın.
3. Verileri ApiKrediTakip'ten tablo tablo `INSERT ... SELECT` ile aktarın
   (IDENTITY sütunları için `SET IDENTITY_INSERT ... ON`).

| Dosya | Rapordaki yeri |
|---|---|
| 01_ddl_kontrol.sql | Soru 6 – DDL |
| 02–06_dml*.sql | Soru 7 – DML 1–5 |
| 07–11_sorgu*.sql | Soru 8 – Sorgu 1–5 |
| 12_transaction.sql | Soru 10 – Transaction |
| 13_view.sql, 14_sp.sql | Soru 11 – View ve saklı yordam |
