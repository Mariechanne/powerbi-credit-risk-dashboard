-- ===========================================
-- PROJET POWER BI : RISQUE DE CREDIT
-- Création de la base de données (MySQL / MariaDB)
-- ===========================================
-- À exécuter une seule fois, avant python/02-preparation.py

CREATE DATABASE IF NOT EXISTS lendingclub
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;