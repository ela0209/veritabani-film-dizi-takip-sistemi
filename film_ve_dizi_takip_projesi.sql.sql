

-- Kullanıcılar
CREATE TABLE Kullanicilar (
    id INT  GENERATED ALWAYS AS  PRIMARY KEY,
    kullanici_adi VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    sifre VARCHAR(100) NOT NULL,
    kayit_tarihi DATE NOT NULL
);

-- Yapım Türleri
CREATE TABLE YapimTurleri (
    id INT  GENERATED ALWAYS AS  PRIMARY KEY,
    ad VARCHAR(20) UNIQUE NOT NULL
);

-- Yapımlar
CREATE TABLE Yapimlar (
    id INT  GENERATED ALWAYS AS  PRIMARY KEY,
    baslik VARCHAR(100) NOT NULL,
    aciklama TEXT,
    yapim_yili INT,
    yapim_turu_id INT,
    puan DECIMAL(2,1),
    FOREIGN KEY (yapim_turu_id) REFERENCES YapimTurleri(id)
);

-- Türler
CREATE TABLE Turler (
    id INT  GENERATED ALWAYS AS  PRIMARY KEY,
    ad VARCHAR(50) UNIQUE NOT NULL
);

-- Yapım-Tür Eşleşmeleri
CREATE TABLE YapimTurEslesmeleri (
    yapim_id INT,
    tur_id INT,
    PRIMARY KEY (yapim_id, tur_id),
    FOREIGN KEY (yapim_id) REFERENCES Yapimlar(id) ON DELETE CASCADE,
    FOREIGN KEY (tur_id) REFERENCES Turler(id) ON DELETE CASCADE
);

-- Bölümler
CREATE TABLE Bolumler (
    id INT  GENERATED ALWAYS AS  PRIMARY KEY,
    yapim_id INT,
    sezon_no INT,
    bolum_no INT,
    baslik VARCHAR(100),
    yayin_tarihi DATE,
    FOREIGN KEY (yapim_id) REFERENCES Yapimlar(id) ON DELETE CASCADE
);

-- İzleme Geçmişi
CREATE TABLE IzlemeGecmisi (
    id INT  GENERATED ALWAYS AS  PRIMARY KEY,
    kullanici_id INT,
    yapim_id INT,
    izlenme_tarihi DATE,
    FOREIGN KEY (kullanici_id) REFERENCES Kullanicilar(id) ON DELETE CASCADE,
    FOREIGN KEY (yapim_id) REFERENCES Yapimlar(id) ON DELETE CASCADE
);

-- Favoriler
CREATE TABLE Favoriler (
    kullanici_id INT,
    yapim_id INT,
    PRIMARY KEY (kullanici_id, yapim_id),
    FOREIGN KEY (kullanici_id) REFERENCES Kullanicilar(id),
    FOREIGN KEY (yapim_id) REFERENCES Yapimlar(id)
);

-- Yorumlar
CREATE TABLE Yorumlar (
    id INT  GENERATED ALWAYS AS  PRIMARY KEY,
    kullanici_id INT,
    yapim_id INT,
    yorum TEXT,
    yorum_tarihi DATE,
    FOREIGN KEY (kullanici_id) REFERENCES Kullanicilar(id),
    FOREIGN KEY (yapim_id) REFERENCES Yapimlar(id)
);


-- Yapım Türleri
INSERT INTO YapimTurleri (ad) VALUES ('film'), ('dizi');

-- Kullanıcılar
INSERT INTO Kullanicilar (kullanici_adi, email, sifre, kayit_tarihi) VALUES
('ayse01', 'ayse01@example.com', 'sifre123', '2024-01-15'),
('mehmet02', 'mehmet02@example.com', 'sifre123', '2024-02-10'),
('zeynep03', 'zeynep03@example.com', 'sifre123', '2024-03-05'),
('ali04', 'ali04@example.com', 'sifre123', '2024-01-25'),
('elif05', 'elif05@example.com', 'sifre123', '2024-04-12'),
('emre06', 'emre06@example.com', 'sifre123', '2024-02-28'),
('selin07', 'selin07@example.com', 'sifre123', '2024-03-20'),
('can08', 'can08@example.com', 'sifre123', '2024-04-01'),
('fatma09', 'fatma09@example.com', 'sifre123', '2024-03-18'),
('burak10', 'burak10@example.com', 'sifre123', '2024-01-30'),
('deniz11', 'deniz11@example.com', 'sifre123', '2024-02-05'),
('melis12', 'melis12@example.com', 'sifre123', '2024-03-08'),
('ahmet13', 'ahmet13@example.com', 'sifre123', '2024-04-09'),
('sude14', 'sude14@example.com', 'sifre123', '2024-05-12'),
('arda15', 'arda15@example.com', 'sifre123', '2024-05-15');

-- Türler
INSERT INTO Turler (ad) VALUES
('Aksiyon'), ('Bilim Kurgu'), ('Dram'), ('Komedi'), ('Romantik'), ('Gerilim'), ('Belgesel');

-- Yapımlar
INSERT INTO Yapimlar (baslik, aciklama, yapim_yili, yapim_turu_id, puan) VALUES
('Inception', 'Rüya içinde rüya.', 2010, 1, 8.8),
('Interstellar', 'Uzayda geçen epik bir macera.', 2014, 1, 8.6),
('HIMYM', 'New Yorkta bir arkadaş grubu.', 2005, 2, 8.9),
('Breaking Bad', 'Kimya öğretmeninin suç dünyasına geçişi.', 2008, 2, 9.5),
('The Matrix', 'Gerçekliğin sorgulandığı bir hikaye.', 1999, 1, 8.7),
('Black Mirror', 'Teknolojik distopyaları konu alan bölümler.', 2011, 2, 8.8),
('Forrest Gump', 'Bir adamın hayat hikayesi.', 1994, 1, 8.8),
('The Crown', 'İngiliz kraliyet ailesi.', 2016, 2, 8.6),
('Avatar', 'Pandora gezegeninde geçen bir film.', 2009, 1, 7.8),
('Dark', 'Zamanda yolculuk temalı Alman dizisi.', 2017, 2, 8.8);

-- Yapım-Tür Eşleşmeleri
INSERT INTO YapimTurEslesmeleri (yapim_id, tur_id) VALUES
(1,1), (1,2),
(2,2), (2,3),
(3,4), (3,5),
(4,1), (4,3),
(5,1), (5,2),
(6,2), (6,6),
(7,3), (7,5),
(8,3), (8,7),
(9,1), (9,2),
(10,2), (10,6);

-- Bölümler
INSERT INTO Bolumler (yapim_id, sezon_no, bolum_no, baslik, yayin_tarihi) VALUES
(3,1,1,'The One Where It All Began','1994-09-22'),
(3,1,2,'The One with the Sonogram','1994-09-29'),
(4,1,1,'Pilot','2008-01-20'),
(4,1,2,'Cat’s in the Bag','2008-01-27'),
(6,1,1,'National Anthem','2011-12-04'),
(10,1,1,'Secrets','2017-12-01');

-- İzleme Geçmişi
INSERT INTO IzlemeGecmisi (kullanici_id, yapim_id, izlenme_tarihi) VALUES
(1, 1, '2024-04-01'),
(1, 3, '2024-04-02'),
(2, 4, '2024-04-03'),
(3, 2, '2024-04-04'),
(3, 3, '2024-04-05'),
(4, 5, '2024-04-06'),
(5, 7, '2024-04-07');

-- Favoriler
INSERT INTO Favoriler (kullanici_id, yapim_id) VALUES
(1, 1), (1, 3),
(2, 4), (3, 2),
(3, 5), (4, 10);

-- Yorumlar
INSERT INTO Yorumlar (kullanici_id, yapim_id, yorum, yorum_tarihi) VALUES
(1, 1, 'Çok etkileyici bir film!', '2024-04-02'),
(2, 3, 'Friends favori dizim!', '2024-04-03'),
(3, 2, 'Bilim kurgu sevenlere öneririm.', '2024-04-04'),
(4, 10, 'Kafam karıştı ama harika bir yapım.', '2024-04-06');

-- ÖNEMLİ !!!!!SORGULARR!!!!!!!
-- Aşama 5: SQL SORGULARI

SELECT baslik, puan FROM Yapimlar ORDER BY puan DESC;
SELECT * FROM Yapimlar WHERE yapim_yili > 2010; 
SELECT kullanici_adi, email FROM Kullanicilar WHERE kullanici_adi ILIKE '%e%'; 
SELECT COUNT(*) AS toplam_izleme FROM IzlemeGecmisi; 
SELECT MAX(puan) AS en_yuksek_puan FROM Yapimlar;
SELECT AVG(yapim_yili) AS ortalama_yil FROM Yapimlar;

SELECT k.kullanici_adi, COUNT(y.id) AS yorum_adedi  

FROM Yorumlar y JOIN Kullanicilar k ON y.kullanici_id = k.id 

 GROUP BY k.kullanici_adi;


SELECT t.ad, AVG(y.puan) AS ort_puan 
 FROM YapimTurEslesmeleri yte 
 JOIN Yapimlar y ON y.id = yte.yapim_id 
 JOIN t ON t.id = yte.tur_id GROUP BY t.ad; 

SELECT k.kullanici_adi, y.baslik, i.izlenme_tarihi FROM IzlemeGecmisi i JOIN Kullanicilar k ON i.kullanici_id = k.id  
JOIN Yapimlar y ON i.yapim_id = y.id;

SELECT b.baslik AS bolum_adi, y.baslik AS yapim_adi FROM Bolumler b 
LEFT JOIN Yapimlar y ON b.yapim_id = y.id;

SELECT * FROM Yapimlar  

WHERE puan = (SELECT MAX(puan) FROM Yapimlar); 

SELECT kullanici_adi FROM Kullanicilar WHERE id NOT IN (SELECT DISTINCT kullanici_id FROM Favoriler);

SELECT * FROM Yapimlar WHERE puan > (SELECT AVG(puan) FROM Yapimlar);

SELECT yapim_id FROM Favoriler 
INTERSECT 
SELECT yapim_id FROM IzlemeGecmisi; 

UPDATE Kullanicilar SET email = 'ayse_yeni@' ;

UPDATE Yapimlar SET puan = puan + 0.5 WHERE ;

SELECT y.baslik, COUNT(f.kullanici_id) AS favori_sayisi FROM Favoriler f 
JOIN Yapimlar y ON f.yapim_id = y.id GROUP BY y.baslik ORDER BY favori_sayisi DESC LIMIT 3;
 