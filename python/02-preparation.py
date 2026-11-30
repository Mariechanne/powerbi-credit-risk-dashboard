# ===========================================
# PROJET POWER BI : RISQUE DE CREDIT
# Préparation des données LendingClub
# ===========================================
# Applique les règles définies dans 01-exploration.ipynb
# À lancer depuis la racine du projet :
#   python python/02-preparation.py

import pandas as pd
from sqlalchemy import create_engine

# -------------------------------------------
# 1. Chargement des variables utiles
# -------------------------------------------
chemin = "data/raw/accepted_2007_to_2018Q4.csv.gz"

colonnes = [
    # Connues à l'octroi
    "id", "issue_d", "loan_amnt", "funded_amnt", "term", "int_rate",
    "installment", "grade", "sub_grade", "fico_range_low", "fico_range_high",
    "annual_inc", "verification_status", "dti", "emp_length",
    "home_ownership", "purpose", "addr_state", "application_type",
    "delinq_2yrs", "inq_last_6mths", "open_acc", "total_acc",
    "revol_bal", "revol_util", "pub_rec", "pub_rec_bankruptcies", "mort_acc",
    # Connues après l'octroi
    "loan_status", "total_pymnt", "total_rec_prncp", "total_rec_int",
    "recoveries", "collection_recovery_fee", "out_prncp",
]

prets = pd.read_csv(chemin, usecols=colonnes, low_memory=False)
print(f"Lignes lues                     : {len(prets):>10,}".replace(",", " "))

# -------------------------------------------
# 2. Suppression des lignes sans statut
# -------------------------------------------
prets = prets.dropna(subset=["loan_status"])
print(f"Après suppression des lignes vides : {len(prets):>10,}".replace(",", " "))

# -------------------------------------------
# 3. Exclusion des prêts hors politique de crédit
# -------------------------------------------
hors = prets["loan_status"].str.startswith("Does not meet")
prets = prets[~hors].copy()
print(f"Après exclusion hors politique  : {len(prets):>10,}".replace(",", " "))

# -------------------------------------------
# 4. Noms de colonnes en français
# -------------------------------------------
noms = {
    "id": "id", "issue_d": "date", "loan_amnt": "montant",
    "funded_amnt": "finance", "term": "duree", "int_rate": "taux",
    "installment": "mensualite", "grade": "note", "sub_grade": "sousnote",
    "annual_inc": "revenu", "verification_status": "verification",
    "dti": "endettement", "emp_length": "anciennete",
    "home_ownership": "logement", "purpose": "objet", "addr_state": "etat",
    "application_type": "demande", "delinq_2yrs": "retards",
    "inq_last_6mths": "consultations", "open_acc": "creditsouverts",
    "total_acc": "creditstotal", "revol_bal": "soldecarte",
    "revol_util": "utilisationcarte", "pub_rec": "incidents",
    "pub_rec_bankruptcies": "faillites", "mort_acc": "creditsimmo",
    "loan_status": "statut", "total_pymnt": "rembourse",
    "total_rec_prncp": "capitalrembourse", "total_rec_int": "interetsperçus",
    "recoveries": "recuperations", "collection_recovery_fee": "fraisrecouvrement",
    "out_prncp": "capitalrestant",
}
prets = prets.rename(columns=noms)

# -------------------------------------------
# 5. Conversion des types
# -------------------------------------------
# Date d'émission : texte "Dec-2015" -> vraie date, puis année
prets["date"] = pd.to_datetime(prets["date"], format="%b-%Y")
prets["annee"] = prets["date"].dt.year

# Score FICO : une seule valeur, le milieu de la fourchette
prets["fico"] = (prets["fico_range_low"] + prets["fico_range_high"]) / 2
prets = prets.drop(columns=["fico_range_low", "fico_range_high"])

print(f"Colonnes après renommage        : {prets.shape[1]}")

# -------------------------------------------
# 6. Recodage des variables
# -------------------------------------------
# Identifiant : texte -> entier
prets["id"] = prets["id"].astype("int64")

# Durée : " 36 months" -> 36
prets["duree"] = prets["duree"].str.extract(r"(\d+)", expand=False).astype(int)

# Logement : regrouper les catégories rares
prets["logement"] = prets["logement"].replace({"ANY": "OTHER", "NONE": "OTHER"})

# Objet : regrouper "educational" (1 seul prêt sur 2011-2015) dans "other"
prets["objet"] = prets["objet"].replace({"educational": "other"})

# Ancienneté : une absence d'information devient une catégorie
prets["anciennete"] = prets["anciennete"].fillna("Non renseignée")

# -------------------------------------------
# 7. Statut final et variable défaut
# -------------------------------------------
statuts_bons = ["Fully Paid"]
statuts_defaut = ["Charged Off", "Default"]

prets["termine"] = prets["statut"].isin(statuts_bons + statuts_defaut).astype(int)
prets["defaut"] = prets["statut"].isin(statuts_defaut).astype(int)

# -------------------------------------------
# Contrôles
# -------------------------------------------
print(f"Prêts terminés                  : {prets['termine'].sum():>10,}".replace(",", " "))
print(f"Dont en défaut                  : {prets['defaut'].sum():>10,}".replace(",", " "))
print("Durées   :", sorted(prets["duree"].unique()))
print("Logement :", sorted(prets["logement"].unique()))

# -------------------------------------------
# 8. Contrôle des valeurs manquantes
# -------------------------------------------
manquants = prets.isna().sum()
manquants = manquants[manquants > 0].sort_values(ascending=False)

print()
print("Valeurs manquantes par colonne :")
print(manquants.to_string())

# -------------------------------------------
# 9. Export vers la base MySQL (XAMPP)
# -------------------------------------------
# Connexion par défaut de XAMPP : utilisateur root, sans mot de passe
moteur = create_engine("mysql+pymysql://root:@localhost:3306/lendingclub?charset=utf8mb4")

prets.to_sql("prets", moteur, if_exists="replace", index=False,
             chunksize=5000, method="multi")

# Vérification : on relit le nombre de lignes directement en SQL
verification = pd.read_sql("SELECT COUNT(*) AS nombre FROM prets", moteur)
print()
print(f"Lignes enregistrées dans MySQL  : {verification['nombre'][0]:>10,}".replace(",", " "))