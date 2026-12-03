-- ===========================================
-- PROJET POWER BI : RISQUE DE CREDIT
-- Modèle en étoile : dimensions et table de faits
-- ===========================================
-- Construit à partir de la table de travail "prets" (python/02-preparation.py)

USE lendingclub;

-- La table de faits dépend des dimensions : on la supprime en premier
DROP TABLE IF EXISTS faits;

-- -------------------------------------------
-- Dimension 1 : notes de risque
-- -------------------------------------------
DROP TABLE IF EXISTS notes;

CREATE TABLE notes (
    note    CHAR(1)     PRIMARY KEY,
    niveau  VARCHAR(20) NOT NULL,
    rang    TINYINT     NOT NULL
);

INSERT INTO notes (note, niveau, rang)
SELECT DISTINCT
    note,
    CASE note
        WHEN 'A' THEN 'Très faible'
        WHEN 'B' THEN 'Faible'
        WHEN 'C' THEN 'Modéré'
        WHEN 'D' THEN 'Élevé'
        WHEN 'E' THEN 'Très élevé'
        WHEN 'F' THEN 'Sévère'
        WHEN 'G' THEN 'Extrême'
    END,
    ASCII(note) - 64
FROM prets;

SELECT * FROM notes ORDER BY rang;

-- -------------------------------------------
-- Dimension 2 : objets du prêt
-- -------------------------------------------
DROP TABLE IF EXISTS objets;

CREATE TABLE objets (
    objet    VARCHAR(30) PRIMARY KEY,
    libelle  VARCHAR(40) NOT NULL,
    famille  VARCHAR(20) NOT NULL
);

INSERT INTO objets (objet, libelle, famille)
SELECT DISTINCT
    objet,
    CASE objet
        WHEN 'debt_consolidation' THEN 'Rachat de dettes'
        WHEN 'credit_card'        THEN 'Carte de crédit'
        WHEN 'home_improvement'   THEN 'Travaux'
        WHEN 'house'              THEN 'Achat immobilier'
        WHEN 'moving'             THEN 'Déménagement'
        WHEN 'renewable_energy'   THEN 'Énergie renouvelable'
        WHEN 'car'                THEN 'Voiture'
        WHEN 'major_purchase'     THEN 'Achat important'
        WHEN 'vacation'           THEN 'Vacances'
        WHEN 'wedding'            THEN 'Mariage'
        WHEN 'medical'            THEN 'Frais médicaux'
        WHEN 'small_business'     THEN 'Création d''entreprise'
        WHEN 'other'              THEN 'Autre'
        ELSE objet
    END,
    CASE
        WHEN objet IN ('debt_consolidation', 'credit_card') THEN 'Refinancement'
        WHEN objet IN ('home_improvement', 'house', 'moving', 'renewable_energy') THEN 'Logement'
        WHEN objet IN ('car', 'major_purchase', 'vacation', 'wedding', 'medical') THEN 'Consommation'
        WHEN objet = 'small_business' THEN 'Professionnel'
        ELSE 'Autre'
    END
FROM prets;

SELECT * FROM objets ORDER BY famille, libelle;

-- -------------------------------------------
-- Dimension 3 : statut de logement
-- -------------------------------------------
DROP TABLE IF EXISTS logements;

CREATE TABLE logements (
    logement  VARCHAR(10) PRIMARY KEY,
    libelle   VARCHAR(30) NOT NULL
);

INSERT INTO logements (logement, libelle) VALUES
    ('MORTGAGE', 'Crédit immobilier en cours'),
    ('OWN',      'Propriétaire'),
    ('RENT',     'Locataire'),
    ('OTHER',    'Autre');

SELECT * FROM logements;

-- -------------------------------------------
-- Dimension 4 : États américains
-- -------------------------------------------
-- Régions : découpage officiel du Bureau du recensement des États-Unis
DROP TABLE IF EXISTS etats;

CREATE TABLE etats (
    etat      CHAR(2)     PRIMARY KEY,
    nom       VARCHAR(30) NOT NULL,
    nomcarte  VARCHAR(30) NOT NULL,
    region    VARCHAR(10) NOT NULL
);

INSERT INTO etats (etat, nom, nomcarte, region) VALUES
    ('CT', 'Connecticut', 'Connecticut', 'Nord-Est'),
    ('ME', 'Maine', 'Maine', 'Nord-Est'),
    ('MA', 'Massachusetts', 'Massachusetts', 'Nord-Est'),
    ('NH', 'New Hampshire', 'New Hampshire', 'Nord-Est'),
    ('RI', 'Rhode Island', 'Rhode Island', 'Nord-Est'),
    ('VT', 'Vermont', 'Vermont', 'Nord-Est'),
    ('NJ', 'New Jersey', 'New Jersey', 'Nord-Est'),
    ('NY', 'New York', 'New York', 'Nord-Est'),
    ('PA', 'Pennsylvanie', 'Pennsylvania', 'Nord-Est'),
    ('IL', 'Illinois', 'Illinois', 'Midwest'),
    ('IN', 'Indiana', 'Indiana', 'Midwest'),
    ('MI', 'Michigan', 'Michigan', 'Midwest'),
    ('OH', 'Ohio', 'Ohio', 'Midwest'),
    ('WI', 'Wisconsin', 'Wisconsin', 'Midwest'),
    ('IA', 'Iowa', 'Iowa', 'Midwest'),
    ('KS', 'Kansas', 'Kansas', 'Midwest'),
    ('MN', 'Minnesota', 'Minnesota', 'Midwest'),
    ('MO', 'Missouri', 'Missouri', 'Midwest'),
    ('NE', 'Nebraska', 'Nebraska', 'Midwest'),
    ('ND', 'Dakota du Nord', 'North Dakota', 'Midwest'),
    ('SD', 'Dakota du Sud', 'South Dakota', 'Midwest'),
    ('DE', 'Delaware', 'Delaware', 'Sud'),
    ('FL', 'Floride', 'Florida', 'Sud'),
    ('GA', 'Géorgie', 'Georgia', 'Sud'),
    ('MD', 'Maryland', 'Maryland', 'Sud'),
    ('NC', 'Caroline du Nord', 'North Carolina', 'Sud'),
    ('SC', 'Caroline du Sud', 'South Carolina', 'Sud'),
    ('VA', 'Virginie', 'Virginia', 'Sud'),
    ('DC', 'District de Columbia', 'District of Columbia', 'Sud'),
    ('WV', 'Virginie-Occidentale', 'West Virginia', 'Sud'),
    ('AL', 'Alabama', 'Alabama', 'Sud'),
    ('KY', 'Kentucky', 'Kentucky', 'Sud'),
    ('MS', 'Mississippi', 'Mississippi', 'Sud'),
    ('TN', 'Tennessee', 'Tennessee', 'Sud'),
    ('AR', 'Arkansas', 'Arkansas', 'Sud'),
    ('LA', 'Louisiane', 'Louisiana', 'Sud'),
    ('OK', 'Oklahoma', 'Oklahoma', 'Sud'),
    ('TX', 'Texas', 'Texas', 'Sud'),
    ('AZ', 'Arizona', 'Arizona', 'Ouest'),
    ('CO', 'Colorado', 'Colorado', 'Ouest'),
    ('ID', 'Idaho', 'Idaho', 'Ouest'),
    ('MT', 'Montana', 'Montana', 'Ouest'),
    ('NV', 'Nevada', 'Nevada', 'Ouest'),
    ('NM', 'Nouveau-Mexique', 'New Mexico', 'Ouest'),
    ('UT', 'Utah', 'Utah', 'Ouest'),
    ('WY', 'Wyoming', 'Wyoming', 'Ouest'),
    ('AK', 'Alaska', 'Alaska', 'Ouest'),
    ('CA', 'Californie', 'California', 'Ouest'),
    ('HI', 'Hawaï', 'Hawaii', 'Ouest'),
    ('OR', 'Oregon', 'Oregon', 'Ouest'),
    ('WA', 'Washington', 'Washington', 'Ouest');

-- Contrôle : tous les États présents dans les prêts sont-ils dans la dimension ?
SELECT DISTINCT etat FROM prets
WHERE etat NOT IN (SELECT etat FROM etats);

-- -------------------------------------------
-- Dimension 5 : calendrier (un jour par ligne, sans interruption)
-- -------------------------------------------
-- Noms des mois en français
SET lc_time_names = 'fr_FR';

DROP TABLE IF EXISTS dates;

CREATE TABLE dates (
    date            DATE        PRIMARY KEY,
    annee           SMALLINT    NOT NULL,
    trimestre       TINYINT     NOT NULL,
    mois            TINYINT     NOT NULL,
    nommois         VARCHAR(12) NOT NULL,
    libelle         VARCHAR(20) NOT NULL,
    periodeanalyse  TINYINT     NOT NULL
);

INSERT INTO dates
WITH RECURSIVE jours AS (
    SELECT DATE('2007-06-01') AS jour
    UNION ALL
    SELECT jour + INTERVAL 1 DAY FROM jours WHERE jour < '2018-12-31'
)
SELECT
    jour,
    YEAR(jour),
    QUARTER(jour),
    MONTH(jour),
    MONTHNAME(jour),
    CONCAT(MONTHNAME(jour), ' ', YEAR(jour)),
    CASE WHEN YEAR(jour) BETWEEN 2011 AND 2015 THEN 1 ELSE 0 END
FROM jours;

SELECT COUNT(*) AS jours, MIN(date) AS debut, MAX(date) AS fin FROM dates;

-- -------------------------------------------
-- Table de faits : un prêt par ligne
-- -------------------------------------------
CREATE TABLE faits (
    id                 BIGINT        PRIMARY KEY,
    -- Clés vers les dimensions
    date               DATE          NOT NULL,
    note               CHAR(1)       NOT NULL,
    objet              VARCHAR(30)   NOT NULL,
    logement           VARCHAR(10)   NOT NULL,
    etat               CHAR(2)       NOT NULL,
    -- Caractéristiques du prêt et de l'emprunteur
    sousnote           CHAR(2)       NOT NULL,
    duree              TINYINT       NOT NULL,
    anciennete         VARCHAR(20)   NOT NULL,
    verification       VARCHAR(20)   NOT NULL,
    statut             VARCHAR(30)   NOT NULL,
    termine            TINYINT       NOT NULL,
    defaut             TINYINT       NOT NULL,
    montant            DECIMAL(10,2) NOT NULL,
    finance            DECIMAL(10,2) NOT NULL,
    taux               DECIMAL(5,2)  NOT NULL,
    mensualite         DECIMAL(10,2) NOT NULL,
    revenu             DECIMAL(14,2) NOT NULL,
    endettement        DECIMAL(7,2),
    fico               DECIMAL(5,1)  NOT NULL,
    utilisationcarte   DECIMAL(6,2),
    -- Résultat du prêt (connu après l'octroi)
    rembourse          DECIMAL(12,2) NOT NULL,
    capitalrembourse   DECIMAL(12,2) NOT NULL,
    interetspercus     DECIMAL(12,2) NOT NULL,
    recuperations      DECIMAL(12,2) NOT NULL,
    fraisrecouvrement  DECIMAL(12,2) NOT NULL,
    perte              DECIMAL(12,2) NOT NULL,
    -- Liens vers les dimensions
    FOREIGN KEY (date)     REFERENCES dates (date),
    FOREIGN KEY (note)     REFERENCES notes (note),
    FOREIGN KEY (objet)    REFERENCES objets (objet),
    FOREIGN KEY (logement) REFERENCES logements (logement),
    FOREIGN KEY (etat)     REFERENCES etats (etat)
);

INSERT INTO faits
SELECT
    id, DATE(date), note, objet, logement, etat,
    sousnote, duree, anciennete, verification, statut, termine, defaut,
    montant, finance, taux, mensualite, revenu, endettement, fico, utilisationcarte,
    rembourse, capitalrembourse, interetspercus, recuperations, fraisrecouvrement,
    -- Perte nette sur un prêt en défaut : capital non remboursé moins ce qui a été récupéré
    CASE
        WHEN defaut = 1 THEN finance - capitalrembourse - (recuperations - fraisrecouvrement)
        ELSE 0
    END
FROM prets;

-- Contrôles
SELECT COUNT(*) AS prets, SUM(termine) AS termines, SUM(defaut) AS defauts FROM faits;