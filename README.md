# IT Destek Talebi Takip Veritabanı

Bir kurumdaki IT destek taleplerini takip etmek için hazırladığım T-SQL tabanlı küçük bir veritabanı projesi.

## Amaç
Kullanıcıların açtığı destek taleplerini, talepleri çözen teknisyenleri ve talep durumlarını tablolarda tutmak; JOIN ve GROUP BY sorgularıyla raporlamak.

## Tablolar
- **Kullanicilar:** Talep açan çalışanlar ve departmanları
- **Teknisyenler:** Talepleri çözen IT personeli
- **Talepler:** Konu, öncelik, durum ve açılış tarihi

## Örnek Sorgular
- Açık taleplerin listesi
- Talep, kullanıcı ve teknisyen bilgisini birleştiren JOIN sorgusu
- Teknisyen başına talep sayısı
- Departman bazında talep sayısı
- Teknisyene atanmamış talepler

## Kullanılan Araçlar
- T-SQL (SQL Server)

## Dosyalar
- `destek_talebi.sql`: Tablolar, örnek veriler ve sorgular

## Geliştirici
Merve Çelik, Bilgisayar Programcılığı öğrencisi
