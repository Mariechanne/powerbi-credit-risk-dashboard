# Risque de crédit LendingClub : tableau de bord Power BI

**Quels emprunteurs font défaut, et le rendement compense-t-il le risque ?**
Analyse de 2,26 millions de prêts entre particuliers, de la donnée brute au tableau de bord interactif.

![Python](https://img.shields.io/badge/Python-3-3776AB?logo=python&logoColor=white)
![pandas](https://img.shields.io/badge/pandas-3.1-150458?logo=pandas&logoColor=white)
![Jupyter](https://img.shields.io/badge/Jupyter-Notebook-F37626?logo=jupyter&logoColor=white)
![SQLAlchemy](https://img.shields.io/badge/SQLAlchemy-2.1-D71F00?logo=sqlalchemy&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL%20%2F%20MariaDB-XAMPP-4479A1?logo=mysql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-Desktop-F2C811?logo=powerbi&logoColor=black)
![DAX](https://img.shields.io/badge/DAX-mesures-12263A)
![Git](https://img.shields.io/badge/Git-GitHub-F05032?logo=git&logoColor=white)
![Données](https://img.shields.io/badge/Données-CC0-2D6A4F)
![Licence](https://img.shields.io/badge/Licence-MIT-C9A227)

![Page d'accueil du tableau de bord](images/01-accueil.png)

---

## Sommaire

- [Le projet en bref](#le-projet-en-bref)
- [Résultats clés](#résultats-clés)
- [Les quatre pages du tableau de bord](#les-quatre-pages-du-tableau-de-bord)
- [Démarche](#démarche)
- [Choix méthodologiques](#choix-méthodologiques)
- [Reproduire le projet](#reproduire-le-projet)
- [Structure du dépôt](#structure-du-dépôt)
- [Limites](#limites)
- [Compétences mobilisées](#compétences-mobilisées)

---

## Le projet en bref

LendingClub a été la plus grande plateforme américaine de prêts entre particuliers. Chaque demande reçoit une **note de risque** (de A à G) qui fixe le taux d'intérêt, puis des investisseurs financent le prêt.

Le tableau de bord s'adresse à **deux publics** :

| Public | Question | Pages |
|---|---|---|
| **Directeur des risques** | Où se concentre le risque, et quel profil d'emprunteur fait défaut ? | Risque, Profils |
| **Investisseur** | Combien rapporte un prêt, une fois les défauts déduits ? | Investisseur |

| Chiffre clé | Valeur |
|---|---|
| Prêts analysés (2007 à 2018) | **2,26 millions** |
| Montant financé | **33,98 milliards $** |
| Prêts terminés retenus pour le risque (émis de 2011 à 2015) | **808 541** |
| Taux de défaut | **18,54 %** |
| Taux de perte | **11,91 %** |
| Rendement net cumulé | **7,52 %** |

---

## Résultats clés

**1. La note de LendingClub classe très bien le risque.**
Le taux de défaut passe de **5,6 %** pour la note A à **47,1 %** pour la note G, soit 8,5 fois plus.

**2. Mais les notes les plus risquées ne paient pas le risque qu'elles prennent.**

| Note | Taux d'intérêt | Taux de défaut | Taux de perte | Rendement net |
|---|---|---|---|---|
| A | 7,2 % | 5,6 % | 2,5 % | 7,3 % |
| **B** | 10,9 % | 12,0 % | 6,3 % | **8,8 %** |
| C | 14,0 % | 20,5 % | 12,0 % | 8,6 % |
| D | 17,3 % | 28,3 % | 18,4 % | 6,9 % |
| E | 20,0 % | 37,0 % | 25,4 % | 4,3 % |
| F | 23,7 % | 42,5 % | 30,8 % | 3,5 % |
| **G** | 25,9 % | 47,1 % | 34,0 % | **1,7 %** |

Le meilleur rendement se trouve sur les notes **B et C**. Au-delà, chaque point de risque supplémentaire **détruit** du rendement : la note G rapporte cinq fois moins que la note B, malgré un taux d'intérêt de près de 26 %.

**3. Quatre caractéristiques de l'emprunteur discriminent fortement le risque.**

| Caractéristique | Du plus sûr | Au plus risqué |
|---|---|---|
| Durée du prêt | 36 mois : 14,0 % | 60 mois : 32,1 % |
| Score FICO | 820 : 4,2 % | 660 : 23,3 % |
| Endettement (DTI) | 0 à 5 % : 12,7 % | 35 à 40 % : 31,2 % |
| Revenu annuel | 150 000 $ et plus : 13,4 % | moins de 30 000 $ : 21,9 % |

**4. L'objet du prêt et la géographie comptent aussi.**
La création d'entreprise est l'objet le plus risqué (**27,2 %**), deux fois plus que le mariage (13,0 %). Les États les plus risqués forment un groupe au **Sud** (Mississippi, Alabama, Oklahoma, Arkansas, Louisiane, Tennessee), derrière le Nebraska (25,3 %).

> Ces relations sont des **corrélations**, pas des effets causaux. Les variables sont liées entre elles (un prêt long est souvent aussi moins bien noté) : mesurer l'effet propre de chacune demanderait une modélisation multivariée.

---

## Les quatre pages du tableau de bord

| Page | Contenu |
|---|---|
| **Accueil** | Cinq indicateurs clés, montant financé et taux de défaut par année d'émission, taux de défaut par note |
| **Risque** | Taux de défaut selon l'objet et la durée du prêt, taux de perte par note |
| **Profils** | Taux de défaut selon le score FICO, l'endettement, le revenu, le logement, carte des États et classement des 10 États les plus risqués |
| **Investisseur** | Rendement net par note, taux d'intérêt et taux de défaut par note |

Chaque page d'analyse dispose de **filtres croisables** (année d'émission, note, durée, famille d'objet) et d'un bouton pour les réinitialiser. Un bandeau de navigation relie les quatre pages.

| Risque | Profils | Investisseur |
|---|---|---|
| ![Page Risque](images/02-risque.png) | ![Page Profils](images/03-profils.png) | ![Page Investisseur](images/04-investisseur.png) |

Les quatre pages en grand format : [aperçu PDF](images/apercu-dashboard.pdf).

**Lecture des couleurs :** chaque dégradé est centré sur la valeur **globale du portefeuille** (18,54 % pour le défaut, 11,91 % pour la perte, 7,52 % pour le rendement). Une barre verte fait mieux que l'ensemble du portefeuille, une barre rouge fait moins bien.

---

## Démarche

```mermaid
flowchart LR
    A["CSV brut<br/>2,26 M de prêts<br/>151 colonnes"] --> B["Exploration<br/>Python, Jupyter"]
    B --> C["Préparation<br/>pandas"]
    C --> D["Base MySQL<br/>table de travail"]
    D --> E["Modèle en étoile<br/>SQL"]
    E --> F["Tableau de bord<br/>Power BI, DAX"]
```

**1. Exploration** (`python/01-exploration.ipynb`)
Tri des 151 variables en trois familles : connues **à l'octroi**, connues **après l'octroi** (à ne jamais utiliser pour expliquer le défaut, sous peine de fuite d'information), et inutiles. Définition du défaut, choix de la période d'analyse, premiers taux de défaut par note, profil, objet et État. Le notebook se termine par une synthèse et un tableau des règles de préparation.

**2. Préparation** (`python/02-preparation.py`)
Chargement des 35 variables utiles, exclusion des prêts hors politique de crédit, noms de colonnes en français, conversion des types, recodage des catégories rares, création des variables `termine` et `defaut`, puis export vers MySQL avec SQLAlchemy.

**3. Modèle en étoile** (`sql/02-modele-etoile.sql`)
Une table de faits (un prêt par ligne, 2 257 919 lignes) reliée à cinq dimensions par des clés étrangères :

```mermaid
erDiagram
    FAITS }o--|| DATES : "date"
    FAITS }o--|| NOTES : "note"
    FAITS }o--|| OBJETS : "objet"
    FAITS }o--|| LOGEMENTS : "logement"
    FAITS }o--|| ETATS : "etat"
```

| Table | Contenu |
|---|---|
| `faits` | montants, taux, profil de l'emprunteur, statut, défaut, remboursements, perte nette |
| `dates` | calendrier quotidien continu de 2007 à 2018 (CTE récursive), avec un indicateur de période d'analyse |
| `notes` | note, libellé du niveau de risque, rang de tri |
| `objets` | objet du prêt, libellé français, famille (refinancement, logement, consommation, professionnel) |
| `logements` | statut de logement en français |
| `etats` | code, nom français, nom anglais pour la carte, région du recensement américain |

La **perte nette** d'un prêt en défaut est calculée en SQL : capital financé, moins capital remboursé, moins les récupérations nettes des frais de recouvrement.

**4. Tableau de bord** (`powerbi/risque-credit-lendingclub.pbix`)
Connexion à MySQL en mode importation, table de mesures DAX dédiée, thème personnalisé (`powerbi/design/theme-lendingclub.json`) et fonds de page conçus sur mesure (`powerbi/design/`).

Quelques mesures DAX :

```dax
Taux de défaut = DIVIDE ( [Défauts], [Prêts terminés] )

Rendement net =
VAR Recu =
    CALCULATE (
        SUM ( Faits[rembourse] ) - SUM ( Faits[fraisrecouvrement] ),
        Faits[termine] = 1,
        Dates[periodeanalyse] = 1
    )
RETURN
    DIVIDE ( Recu - [Montant financé terminé], [Montant financé terminé] )

Taux de défaut fiable =
IF ( [Prêts terminés] >= 1000, [Taux de défaut] )
```

---

## Choix méthodologiques

| Sujet | Choix | Raison |
|---|---|---|
| **Définition du défaut** | Charged Off ou Default = 1, Fully Paid = 0 | Les prêts en cours n'ont pas encore de résultat |
| **Période du risque et du rendement** | Prêts émis de **2011 à 2015**, terminés uniquement | Au-delà de 2015, une grande partie des prêts est encore en cours en 2018 : les inclure sous-estimerait le défaut (censure à droite). Avant 2011, les volumes sont trop faibles |
| **Période de l'activité** | Toutes les années, tous les statuts | Le volume financé ne dépend pas du résultat des prêts |
| **Prêts hors politique de crédit** | 2 749 prêts exclus | Accordés selon une ancienne politique, non comparables (0,2 % des prêts terminés) |
| **Effectifs trop faibles** | Endettement de 40 % et plus exclu du graphique, États de moins de 1 000 prêts terminés neutralisés sur la carte et le classement | Un taux calculé sur quelques prêts n'est pas fiable |
| **Couleurs** | Dégradés centrés sur la valeur globale du portefeuille, pas sur la médiane | Répondre à la question métier : mieux ou moins bien que l'ensemble ? |
| **Variables connues après l'octroi** | Utilisées seulement pour mesurer le résultat (défaut, perte, rendement) | Éviter toute fuite d'information |

---

## Reproduire le projet

Deux façons d'obtenir le tableau de bord, selon le besoin :

| Fichier | Contenu | Pour qui |
|---|---|---|
| `powerbi/risque-credit-lendingclub.pbix` | Rapport complet, **données incluses** (79 Mo) | Consulter le tableau de bord tout de suite, sans rien installer d'autre que Power BI Desktop |
| `powerbi/risque-credit-lendingclub.pbit` | Modèle **sans données** : pages, thème, relations, mesures DAX, colonnes calculées (moins de 1 Mo) | Reconstruire le projet de bout en bout à partir des données brutes |

**Option rapide :** télécharger le `.pbix` et l'ouvrir dans Power BI Desktop.

**Option complète :** suivre les étapes ci-dessous, puis ouvrir le `.pbit`. Power BI demande le serveur (`localhost`) et la base (`lendingclub`), charge les données depuis MySQL, et produit un tableau de bord identique au `.pbix`.

**Prérequis :** Python 3.11 ou plus récent (projet réalisé avec Python 3.14, exigé par pandas 3), XAMPP (MySQL ou MariaDB), Power BI Desktop, [MySQL Connector/NET 8.2.0](https://downloads.mysql.com/archives/c-net/) (les versions 9 ne sont pas reconnues par Power BI Desktop).

**1. Cloner le dépôt et installer l'environnement**

```powershell
git clone https://github.com/Mariechanne/powerbi-credit-risk-dashboard.git
cd powerbi-credit-risk-dashboard
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
```

**2. Télécharger les données**

Télécharger `accepted_2007_to_2018Q4.csv.gz` depuis le jeu de données [Lending Club Loan Data](https://www.kaggle.com/datasets/wordsforthewise/lending-club) sur Kaggle (licence CC0, environ 375 Mo) et le placer dans `data/raw/`. Le fichier n'est pas versionné en raison de sa taille.

**3. Préparer MySQL**

Démarrer MySQL depuis le panneau XAMPP. Dans `my.ini`, section `[mysqld]`, régler `max_allowed_packet=64M` pour permettre l'import par lots.

**4. Lancer le pipeline, dans cet ordre** (depuis la racine du projet, dans PowerShell)

```powershell
C:\xampp\mysql\bin\mysql.exe -u root -e "source sql/01-creation-base.sql"
python python/02-preparation.py
C:\xampp\mysql\bin\mysql.exe -u root --default-character-set=utf8mb4 lendingclub -e "source sql/02-modele-etoile.sql"
```

Contrôles attendus : 2 257 919 prêts, dont 1 345 350 terminés et 268 599 en défaut. Le script Python prend plusieurs minutes (lecture de 375 Mo puis écriture de 2,26 millions de lignes dans MySQL).

**5. Ouvrir le modèle Power BI**

Ouvrir `powerbi/risque-credit-lendingclub.pbit`, renseigner le serveur `localhost` et la base `lendingclub`, puis cliquer sur **Charger**. Les cartes doivent afficher 2,26 M de prêts, 18,54 % de défaut et 7,52 % de rendement net.

> **Sécurité :** la connexion utilise le compte `root` de XAMPP sans mot de passe. C'est acceptable pour un projet local, jamais pour un serveur accessible en réseau.

---

## Structure du dépôt

```
powerbi-credit-risk-dashboard/
├── data/
│   ├── raw/                 # CSV LendingClub (non versionné)
│   └── processed/
├── python/
│   ├── 01-exploration.ipynb
│   └── 02-preparation.py
├── sql/
│   ├── 01-creation-base.sql
│   └── 02-modele-etoile.sql
├── powerbi/
│   ├── risque-credit-lendingclub.pbix   # rapport avec données
│   ├── risque-credit-lendingclub.pbit   # modèle sans données
│   └── design/              # thème JSON et fonds de page (PNG, SVG)
├── images/                  # captures et aperçu PDF du tableau de bord
├── requirements.txt
├── LICENSE
└── README.md
```

---

## Limites

- **Rendement cumulé, pas annuel :** le rendement net est mesuré sur toute la vie du prêt (3 ou 5 ans). Il ne se compare donc pas directement à un taux annuel.
- **Taux d'intérêt et taux de défaut :** le premier est annuel, le second porte sur toute la vie du prêt. Leur comparaison montre une tendance, pas une marge exacte ; c'est le rendement net qui fait le bilan précis.
- **Corrélation et causalité :** les écarts observés ne mesurent pas l'effet propre de chaque variable.
- **Identifiant retiré du modèle Power BI :** la colonne `id` est supprimée dans Power Query pour garder le fichier sous la limite de 100 Mo de GitHub ; elle reste disponible dans MySQL.
- **Données historiques :** LendingClub a cessé son activité de prêts entre particuliers fin 2020. Les résultats décrivent le marché de 2007 à 2018.

---

## Compétences mobilisées

| Domaine | Ce qui a été fait |
|---|---|
| **Analyse de données** | Tri des variables, détection des fuites d'information, gestion de la censure à droite, règles de fiabilité sur les petits effectifs |
| **Python** | pandas sur 2,26 millions de lignes, notebook documenté, script de préparation reproductible, export SQLAlchemy |
| **SQL** | Création de base, modèle en étoile, clés primaires et étrangères, CTE récursive, calcul de la perte nette, contrôles de cohérence |
| **Power BI** | Modélisation, table de dates, tri par colonne, groupes et colonnes calculées, mesures DAX, mise en forme conditionnelle, filtre N premiers, carte de formes, navigation par boutons |
| **Design** | Charte graphique, thème JSON, fonds de page sur mesure, code couleur cohérent sur les quatre pages |
| **Communication** | Tableau de bord pensé pour deux publics, conclusions chiffrées, limites explicitées |

---

## Auteure

**Marie Chandeste Melvina MEDETADJI MIGAN**, étudiante en Master 1 Sciences des données pour l'économie, Université de Lille.

[GitHub](https://github.com/Mariechanne) · [Portfolio](https://mariechanne.github.io)

Données : LendingClub, via Kaggle, licence CC0. Code : licence MIT.
