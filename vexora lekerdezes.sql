CREATE DATABASE IF NOT EXISTS vexora_detailing
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE vexora_detailing;

CREATE TABLE adminisztratorok (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nev VARCHAR(120) NOT NULL,
    email VARCHAR(190) NOT NULL UNIQUE,
    jelszo VARCHAR(255) NOT NULL,
    utolso_belepes DATETIME NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP 
);

CREATE TABLE szolgaltatasok (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nev VARCHAR(140) NOT NULL,
    rovid_leiras VARCHAR(255) NULL,
    leiras TEXT NULL,
    alap_ar INT UNSIGNED NOT NULL,
    akcios_ar INT UNSIGNED NULL,
    becsult_ora DECIMAL(5,2) NOT NULL DEFAULT 1,
    sorrend INT NOT NULL DEFAULT 0,
    letrehozva DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    modositva DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE ajanlatkeresek (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    jarmu_kategoria_id INT UNSIGNED NOT NULL,
    ugyfel_nev VARCHAR(140) NOT NULL,
    telefon VARCHAR(40) NOT NULL,
    email VARCHAR(190) NOT NULL,
    jarmu_tipus_rendszam VARCHAR(120) NOT NULL,
    megjegyzes TEXT NULL,
    alkalmazott_arszorzo DECIMAL(4,2) NOT NULL,
    alkalmazott_idoszorzo DECIMAL(4,2) NOT NULL,
    vegosszeg_ft INT UNSIGNED NOT NULL,
    becsult_munkaora DECIMAL(6,2) NOT NULL
);

CREATE TABLE kapcsolat_uzenetek (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nev VARCHAR(140) NOT NULL,
    email VARCHAR(190) NOT NULL,
    telefon VARCHAR(40) NULL,
    uzenet TEXT NOT NULL,
    megvalaszolva TINYINT(1) NOT NULL DEFAULT 0,
    letrehozva DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE kapcsolat_uzenetek (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nev VARCHAR(140) NOT NULL,
    email VARCHAR(190) NOT NULL,
    telefon VARCHAR(40) NULL,
    uzenet TEXT NOT NULL,
    megvalaszolva TINYINT(1) NOT NULL DEFAULT 0,
    letrehozva DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

	 
	 
);
INSERT INTO szolgaltatasok (nev, rovid_leiras, leiras, alap_ar, akcios_ar, becsult_ora, sorrend) VALUES
('Utastér porszívózása', 'Utastér', NULL, 3500, NULL, 0.42, 1),
('Műszerfal és középkonzol tisztítása', 'Utastér', NULL, 2500, NULL, 0.33, 2),
('Belső ablaktisztítás', 'Utastér', NULL, 1800, NULL, 0.25, 3),
('Ajtókárpitok tisztítása', 'Utastér', NULL, 3000, NULL, 0.42, 4),
('Szellőzőrácsok tisztítása', 'Utastér', NULL, 1500, NULL, 0.25, 5),
('Csomagtartó porszívózása', 'Utastér', NULL, 1800, NULL, 0.25, 6),
('Első szövetülések mélytisztítása', 'Kárpit és bőr', NULL, 6500, NULL, 0.75, 7),
('Hátsó üléssor mélytisztítása', 'Kárpit és bőr', NULL, 5500, NULL, 0.67, 8),
('Padlókárpit mélytisztítása', 'Kárpit és bőr', NULL, 4500, NULL, 0.58, 9),
('Kivehető szőnyegek mosása', 'Kárpit és bőr', NULL, 2200, NULL, 0.33, 10),
('Bőrülések tisztítása és ápolása', 'Kárpit és bőr', NULL, 8000, NULL, 0.92, 11),
('Állatszőr eltávolítása', 'Kárpit és bőr', NULL, 4000, NULL, 0.58, 12),
('Karosszéria kézi mosása', 'Külső tisztítás és ápolás', NULL, 4500, NULL, 0.50, 13),
('Felnik részletes tisztítása', 'Külső tisztítás és ápolás', NULL, 3000, NULL, 0.42, 14),
('Gumiabroncsok oldalfalának ápolása', 'Külső tisztítás és ápolás', NULL, 1500, NULL, 0.17, 15),
('Rovarmaradványok eltávolítása', 'Külső tisztítás és ápolás', NULL, 2000, NULL, 0.25, 16),
('Karosszéria viaszolása', 'Külső tisztítás és ápolás', NULL, 6500, NULL, 0.75, 17),
('Külső műanyag elemek ápolása', 'Külső tisztítás és ápolás', NULL, 2500, NULL, 0.33, 18);
INSERT INTO adminisztratorok(id,nev,email,jelszo,utolso_belepes) VALUES
(1,'admin','ozjanos@gmail.com','admin',NULL);
