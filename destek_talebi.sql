-- IT Destek Talebi Takip Veritabanı (T-SQL)

-- 1) TABLOLAR
CREATE TABLE Kullanicilar (
    KullaniciID INT PRIMARY KEY,
    AdSoyad NVARCHAR(100) NOT NULL,
    Departman NVARCHAR(50)
);

CREATE TABLE Teknisyenler (
    TeknisyenID INT PRIMARY KEY,
    AdSoyad NVARCHAR(100) NOT NULL
);

CREATE TABLE Talepler (
    TalepID INT PRIMARY KEY,
    KullaniciID INT NOT NULL REFERENCES Kullanicilar(KullaniciID),
    TeknisyenID INT NULL REFERENCES Teknisyenler(TeknisyenID),
    Konu NVARCHAR(200) NOT NULL,
    Oncelik NVARCHAR(20),
    Durum NVARCHAR(20),
    AcilisTarihi DATE
);

-- 2) ÖRNEK VERİLER
INSERT INTO Kullanicilar VALUES
(1, N'Ayşe Demir', N'Muhasebe'),
(2, N'Mehmet Kaya', N'İnsan Kaynakları'),
(3, N'Zeynep Arslan', N'Satış');

INSERT INTO Teknisyenler VALUES
(1, N'Can Yıldız'),
(2, N'Elif Şahin');

INSERT INTO Talepler VALUES
(1, 1, 1, N'Yazıcı çalışmıyor', N'Yüksek', N'Açık', '2026-12-01'),
(2, 2, 2, N'E-posta şifresi sıfırlama', N'Orta', N'Kapalı', '2026-12-02'),
(3, 3, 1, N'İnternet bağlantısı yavaş', N'Yüksek', N'Açık', '2026-12-03'),
(4, 1, 2, N'Excel açılmıyor', N'Düşük', N'Kapalı', '2026-12-04'),
(5, 3, NULL, N'Yeni bilgisayar kurulumu', N'Orta', N'Açık', '2026-12-05');

-- 3) SORGULAR

-- Açık talepler
SELECT TalepID, Konu, Oncelik
FROM Talepler
WHERE Durum = N'Açık';

-- Talep, kullanıcı ve teknisyen bilgisi (JOIN)
SELECT t.TalepID, t.Konu, k.AdSoyad AS Kullanici, te.AdSoyad AS Teknisyen
FROM Talepler t
JOIN Kullanicilar k ON t.KullaniciID = k.KullaniciID
LEFT JOIN Teknisyenler te ON t.TeknisyenID = te.TeknisyenID;

-- Teknisyen başına talep sayısı
SELECT te.AdSoyad, COUNT(*) AS TalepSayisi
FROM Talepler t
JOIN Teknisyenler te ON t.TeknisyenID = te.TeknisyenID
GROUP BY te.AdSoyad;

-- Departman bazında talep sayısı
SELECT k.Departman, COUNT(*) AS TalepSayisi
FROM Talepler t
JOIN Kullanicilar k ON t.KullaniciID = k.KullaniciID
GROUP BY k.Departman
ORDER BY TalepSayisi DESC;

-- Teknisyene atanmamış talepler
SELECT TalepID, Konu
FROM Talepler
WHERE TeknisyenID IS NULL;
