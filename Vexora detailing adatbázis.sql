CREATE DATABASE IF NOT EXISTS vexora_detailing
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE vexora_detailing;

CREATE TABLE adminisztratorok (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nev VARCHAR(120) NOT NULL,
    email VARCHAR(190) NOT NULL UNIQUE,
    jelszo_hash VARCHAR(255) NOT NULL,
    szerepkor ENUM('admin', 'operator') NOT NULL DEFAULT 'admin',
    aktiv TINYINT(1) NOT NULL DEFAULT 1,
    utolso_belepes DATETIME NULL,
    letrehozva DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE szolgaltatasok (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nev VARCHAR(140) NOT NULL,
    rovid_leiras VARCHAR(255) NULL,
    leiras TEXT NULL,
    alap_ar INT UNSIGNED NOT NULL,
    akcios_ar INT UNSIGNED NULL,
    becsult_ora DECIMAL(5,2) NOT NULL DEFAULT 1.00,
    kiemelt TINYINT(1) NOT NULL DEFAULT 0,
    aktiv TINYINT(1) NOT NULL DEFAULT 1,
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

CREATE TABLE ajanlat_tetelek (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    ajanlatkeres_id INT UNSIGNED NOT NULL,
    szolgaltatas_id INT UNSIGNED NOT NULL,
    szolgaltatas_nev VARCHAR(140) NOT NULL,
    egysegar_ft INT UNSIGNED NOT NULL,
    szamitott_ar_ft INT UNSIGNED NOT NULL,
    szamitott_ora DECIMAL(5,2) NOT NULL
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
INSERT INTO szolgaltatasok (nev, rovid_leiras, leiras, alap_ar, akcios_ar, becsult_ora, kiemelt, sorrend) VALUES
('Külső-belső prémium tisztítás', 'Alapos külső mosás és teljes belső tér takarítás', 'Részletes külső tisztítás, felniápolás, porszívózás, műanyag- és kárpittisztítás.', 25000, NULL, 3.00, 1, 1),
('Többlépcsős polírozás', 'Karcok és hologramok eltüntetése a mély fényért', 'Fényezésdekontaminálás után több lépcsős gépi polírozás a maximális fényesség érdekében.', 65000, NULL, 10.00, 1, 2),
('Kerámia bevonat', 'Tartós védelem a fényezésnek és könnyebb tisztíthatóság', 'Professzionális kerámia bevonat felvitele a hosszú távú UV-, vegyszer- és karcállóságért.', 95000, NULL, 12.00, 1, 3),
('Bőrápolás', 'Bőrülések és bőrborítások tisztítása, táplálása és védelme', 'Kíméletes bőrtisztítás és hidratáló ápolás a gyári, matt felület megőrzésével.', 20000, NULL, 2.50, 0, 4),
('Motortér-tisztítás', 'Szakszerű motortér-ápolás és konzerválás', 'Motortér zsírtalanítása, tisztítása és műanyagfelületek ápolása.', 15000, NULL, 1.50, 0, 5);

