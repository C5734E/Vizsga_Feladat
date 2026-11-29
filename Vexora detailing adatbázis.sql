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

