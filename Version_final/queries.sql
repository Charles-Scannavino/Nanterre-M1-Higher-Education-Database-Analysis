##########IV. Interrogation Simple et Mise à Jour de la Base
# IV_1 Liste des sigles et intitules des types de formations : 
Select sigle, intitule 
from formations_etablissements
order by sigle;

# IV_2 Total des effectifs par rentrée universitaire :
SELECT rentree_universitaire, SUM(effectif) AS effectif
FROM effectif_etudiants
GROUP BY rentree_universitaire
ORDER BY rentree_universitaire;

# IV_3 Nombre total d’étudiants par sexe :
SELECT sexe, SUM(effectif) AS total_etudiants
FROM effectif_etudiants
GROUP BY sexe;

# IV_4 Nombre d’étudiants par secteur :
SELECT secteur_de_l_etablissement, SUM(effectif) AS total_etudiants
FROM effectif_etudiants
GROUP BY secteur_de_l_etablissement;

# IV_5 Effectifs totaux par niveau géographique :
SELECT niveau_geographique, SUM(effectif) AS total_etudiants
FROM effectif_etudiants
GROUP BY niveau_geographique;

# IV_6 Liste des départements et de leurs régions associées :
SELECT d.numero AS departement_numero, d.intitule AS departement_intitule, r.intitule AS region_intitule
FROM departements d
LEFT JOIN regions_administratives r ON d.region_ref = r.numero
ORDER BY d.numero;


# IV_7 Nombre de communes par département :
SELECT departement_ref, COUNT(*) AS total_communes
FROM communes
GROUP BY departement_ref
ORDER BY total_communes DESC;

# IV_8 Étudiants par commune pour l'année universitaire 2023

SELECT c.nom AS commune_nom, SUM(e.effectif) AS total_etudiants
FROM effectif_etudiants e
JOIN communes c ON e.commune_ref = c.id
WHERE e.rentree_universitaire = 2023
GROUP BY c.nom
ORDER BY total_etudiants DESC;

# IV_9 Liste les 5 communes avec le plus d'étudiants en 2023
SELECT c.nom AS commune_nom, SUM(e.effectif) AS total_etudiants
FROM effectif_etudiants e
JOIN communes c ON e.commune_ref = c.id
WHERE e.rentree_universitaire = 2023
GROUP BY c.nom
ORDER BY total_etudiants DESC
LIMIT 5;


# IV_10 Liste des départements ayant des étudiants dans plusieurs communes
SELECT d.numero AS departement_numero, d.intitule AS departement_nom, COUNT(DISTINCT e.commune_ref) AS nb_communes
FROM effectif_etudiants e
JOIN communes c ON e.commune_ref = c.id
JOIN departements d ON c.departement_ref = d.numero
GROUP BY d.numero, d.intitule
HAVING COUNT(DISTINCT e.commune_ref) > 1
ORDER BY nb_communes DESC;

# IV_11 Liste des formations suivies par des étudiants uniquement dans l'année 2023
# Il n'y en a pas
SELECT DISTINCT f.sigle, f.intitule 
FROM formations_etablissements f
WHERE f.sigle IN (
    SELECT e.formations_etablissements_ref
    FROM effectif_etudiants e
    WHERE e.rentree_universitaire = 2023
)
AND f.sigle NOT IN (
    SELECT e.formations_etablissements_ref
    FROM effectif_etudiants e
    WHERE e.rentree_universitaire != 2023
);

# IV_12 On veut savoir s'il y a des formations non référencées dans la table des effectifs_etudiants
# Toutes les formations sont bien référencées
SELECT f.sigle, f.intitule 
FROM formations_etablissements f
WHERE f.sigle NOT IN (
    SELECT DISTINCT e.formations_etablissements_ref
    FROM effectif_etudiants e
);
# IV_13 Insertion d'un étudiant qui est scolarisé dans un établissement privés
INSERT INTO effectif_etudiants (
    id, rentree_universitaire, niveau_geographique, commune_ref, 
    formations_etablissements_ref, secteur_de_l_etablissement, sexe, 
    effectif, effectifhdccpge, effectif_dut, effectif_ing, effectif_form_ens, 
    effectif_apprentis_en_sts, geo_id, uucr_id
) 
VALUES (
    208, 2024, 'Commune', '1204', 'STS', 
    'Établissements publics', '1', 
    1, 0, 0, 0, 0, 
    1, '13', 'UU00758'
);

# IV_14 Insertion d'un enregistrement pour un étudiant dans un établissement privé
INSERT INTO effectif_etudiants (
    id, rentree_universitaire, niveau_geographique, commune_ref, 
    formations_etablissements_ref, secteur_de_l_etablissement, sexe, 
    effectif, effectifhdccpge, effectif_dut, effectif_ing, effectif_form_ens, 
    effectif_apprentis_en_sts, geo_id, uucr_id
) 
VALUES (
    205, 2024, 'Commune', '1307', 'CPGE', 
    'Établissements publics', '1', 
    25, 0, 5, 10, 5, 
    5, '12', 'UU00760'
);

# IV_15 Insertion d'un étudiant qui est scolarisé dans un établissement privés
INSERT INTO effectif_etudiants (
    id, rentree_universitaire, niveau_geographique, commune_ref, 
    formations_etablissements_ref, secteur_de_l_etablissement, sexe, 
    effectif, effectifhdccpge, effectif_dut, effectif_ing, effectif_form_ens, 
    effectif_apprentis_en_sts, geo_id, uucr_id
) 
VALUES (
    207, 2024, 'Commune', '1204', 'STS', 
    'Établissements privés', '2', 
    1, 0, 0, 0, 0, 
    1, '13', 'UU00759'
);


# IV_16 Mise à jour de l'effectif pour l'année 2023 dans une ville spécifique
UPDATE effectif_etudiants
SET effectif = 150 
WHERE rentree_universitaire = 2023
  AND commune_ref = '1204' 
  AND formations_etablissements_ref = 'STS';
  
# IV_17 Mise à jour de l'effectif pour 2023 dans une ville pour un secteur d'établissement particulier
UPDATE effectif_etudiants
SET effectif = 75
WHERE rentree_universitaire = 2023
  AND commune_ref = '1402' 
  AND secteur_de_l_etablissement = 'Établissements privés'; 

# IV_18 Mise à jour du sexe d'un étudiant spécifique
UPDATE effectif_etudiants
SET sexe = '1' 
WHERE id = 485 
  AND rentree_universitaire = 2023; 

# IV_19 Supprimer des enregistrements de régions administratives pour ce qui est hors hexagone
DELETE FROM regions_administratives WHERE numero IN('R01','R02','R03','R04','R05','R06');
# IV_20 Supprimer des enregistrements de la table département pour ce qui est hors hexagone:

DELETE FROM departements WHERE region_ref NOT IN (SELECT numero FROM regions_adminstratives);


###########V. Analyse et Synthèse de la Base
# V1 Effectifs par département :
SELECT departements.numero, departements.intitule, SUM(effectif) AS total_effectif
FROM effectif_etudiants
JOIN communes ON effectif_etudiants.commune_ref = communes.id
JOIN departements ON communes.departement_ref = departements.numero
GROUP BY departements.numero, departements.intitule;


# V_2 Effectifs par région hors Île-de-France (2001-2023) :
SELECT region,
       SUM(IF(rentree_universitaire = 2001, effectif, 0)) AS '2001',
       SUM(IF(rentree_universitaire = 2023, effectif, 0)) AS '2023'
FROM v_etudiants
WHERE reg_ref <> 'R11'
GROUP BY region
ORDER BY region;


# V_3  Les 3 départements ayant le plus d'étudiants :
SELECT c.departement_ref, SUM(e.effectif) AS total_effectif
FROM effectif_etudiants e
JOIN communes c ON e.commune_ref = c.id
GROUP BY c.departement_ref
ORDER BY total_effectif DESC
LIMIT 3;



# V_4 Départements avec des communes mais sans étudiants
SELECT d.numero, d.intitule
FROM departements d
WHERE d.numero IN (
    SELECT c.departement_ref
    FROM communes c
)
AND d.numero NOT IN (
    SELECT c.departement_ref
    FROM communes c
    JOIN effectif_etudiants e ON c.id = e.commune_ref
);



# V_5 Régions sans formation référencée dans les effectifs
SELECT r.numero, r.intitule
FROM regions_administratives r
WHERE r.numero NOT IN (
    SELECT DISTINCT geo_id
    FROM effectif_etudiants
);


# V_6 Étudiants des régions avec plus de 10 000 étudiants 
SELECT r.intitule AS region_nom, e.effectif
FROM effectif_etudiants e
JOIN regions_administratives r ON e.geo_id = r.numero
WHERE r.numero IN (
    SELECT geo_id
    FROM effectif_etudiants
    GROUP BY geo_id
    HAVING SUM(effectif) > 10000
);



# V_7 Étudiants dans les communes ayant plus de 5 formations différentes
SELECT c.nom AS commune_nom, SUM(e.effectif) AS total_effectif
FROM communes c
JOIN effectif_etudiants e ON c.id = e.commune_ref
WHERE c.id IN (
    SELECT commune_ref
    FROM effectif_etudiants
    GROUP BY commune_ref
    HAVING COUNT(DISTINCT formations_etablissements_ref) > 5
)
GROUP BY c.nom;

# V_8 Liste des communes sans étudiants
SELECT d.numero, d.intitule 
FROM departements d
WHERE d.numero IN (
    SELECT c.departement_ref 
    FROM communes c
    WHERE c.id NOT IN (
        SELECT e.commune_ref 
        FROM effectif_etudiants e
    )
);

# V_9 Liste des régions sans étudiants 
# On observe que toutes les régions ont des étudiants ce qu'on avait confirmé auparavant en regardant les effectifs.
SELECT r.numero, r.intitule 
FROM regions_administratives r
WHERE r.numero NOT IN (
    SELECT d.region_ref
    FROM departements d
    JOIN communes c ON d.numero = c.departement_ref
    JOIN effectif_etudiants e ON c.id = e.commune_ref
    WHERE e.rentree_universitaire = 2023
);

# V_10 Les formations uniquement enseignés dans des établissements publics
SELECT DISTINCT e.formations_etablissements_ref
FROM effectif_etudiants e
WHERE e.formations_etablissements_ref NOT IN (
    SELECT DISTINCT e.formations_etablissements_ref
    FROM effectif_etudiants e
    WHERE e.secteur_de_l_etablissement != 'Établissements publics'
);

# V_11 Moyenne des effectifs étudiants par secteur d'établissement
SELECT rentree_universitaire, secteur_de_l_etablissement, AVG(effectif) AS moyenne_effectif
FROM effectif_etudiants
GROUP BY rentree_universitaire, secteur_de_l_etablissement
ORDER BY rentree_universitaire, moyenne_effectif DESC;


# V_12 Moyenne des effectifs par sexe entre chaque types d'établissements au fil des ans 
SELECT rentree_universitaire, sexe, AVG(effectif) AS moyenne_effectif
FROM effectif_etudiants
GROUP BY rentree_universitaire, sexe
ORDER BY rentree_universitaire, moyenne_effectif DESC;



#############VI. Interrogation Avancée de la Base
# VI_1 Procédure pour l’évolution des effectifs par département 
DELIMITER $$
CREATE PROCEDURE EvolutionEffectifDepartement(IN departement_id VARCHAR(10))
BEGIN
    SELECT rentree_universitaire AS annee, SUM(effectif) AS effectif
    FROM v_etudiants
    WHERE dep_ref = departement_id
    GROUP BY rentree_universitaire
    ORDER BY rentree_universitaire;
END $$
DELIMITER ;

# VI_2 Procédure pour l’évolution des effectifs par région 
DELIMITER $$
CREATE PROCEDURE EvolutionEffectifRegion(IN region_id VARCHAR(10))
BEGIN
    SELECT rentree_universitaire AS annee, SUM(effectif) AS effectif
    FROM v_etudiants
    WHERE reg_ref = region_id
    GROUP BY rentree_universitaire
    ORDER BY rentree_universitaire;
END $$
DELIMITER ;

# VI_3 Créer une vue pour simplifier l’accès aux données 
CREATE VIEW V_etudiants AS 
SELECT e.id, e.rentree_universitaire, e.niveau_geographique, e.commune_ref, c.nom AS 'commune',
       d.numero AS 'dep_ref', d.intitule AS 'departement',
       r.numero AS 'reg_ref', r.intitule AS 'region',
       e.formations_etablissements_ref AS 'formation_ref', f.intitule AS 'formation',
       e.effectif, e.geo_id, e.uucr_id
FROM effectif_etudiants AS e 
LEFT JOIN communes AS c ON e.commune_ref = c.id 
LEFT JOIN departements AS d ON c.departement_ref = d.numero
LEFT JOIN regions_administratives AS r ON d.region_ref = r.numero
LEFT JOIN formations_etablissements AS f ON e.formations_etablissements_ref = f.sigle;

# VI_4 Créer une CTE qui liste les communes qui ont plus de 100000 étudiants en 2023

WITH total_effectif_commune AS (
    SELECT c.nom AS Commune, SUM(e.effectif) AS Effectif
    FROM effectif_etudiants e
    JOIN communes c ON e.commune_ref = c.id
    WHERE e.rentree_universitaire = 2023
    GROUP BY c.nom
)
SELECT Commune, Effectif
FROM total_effectif_commune
WHERE Effectif > 100000
ORDER BY Effectif DESC;

######## Partie VII 

# index - je reprends les éléments du dump qui affiche les différents tables de ma base.

# VII_1 etudiants.commune_ref : il s'agit des champs : 
# formations_etablissements_ref, uucr_id, rentree_unoiversitaire et commune_ref
/*KEY formations_etablissements_ref_idx (formations_etablissements_ref),
KEY uucr_id (uucr_id(1)) USING BTREE,
KEY rentree_universitaire (rentree_universitaire) USING BTREE,
KEY communes_ref_idx (commune_ref),
*/

# VII_2 communes.departement_ref : il s'agirt de la clé primaire 
# KEY departement_ref_idx (departement_ref),

# VII_3 departements.region_ref : il s'agit de la clé primaire   
# KEY region_ref_idx (region_ref),

# VII_4 formations_etablissements : il s'agit de la clé primaire
#ALTER TABLE formations_etablissements
#ADD KEY sigle_idx (sigle); 

/*
Voici plusieurs scripts Python que je joins à ce fichier sql. 
J'ai placé ces scripts Python dans des zones de texte pour que le fichier sql puisse compiler.

# Code Python :

# Graphiques Comparaison Effectifs
/*
import numpy as np
import matplotlib.pyplot as plt
import pandas as pd
import sys

#df = pd.DataFrame()

if len(sys.argv) < 2:
    df = pd.read_csv('/Users/charles/Desktop/Nanterre/2024-2025/s1/Bases_de_donnees_avances/Projet/Carte_regions_python/evolution_effectifs.csv', delimiter = ';')
else:
    df = pd.read_csv(sys.argv[1])

# Vérification des données
print(df.head())

# Créer un graphique à barres
plt.figure(figsize=(12, 6))
plt.bar(df['annee'], df['effectif'], color='blue', alpha=0.7)

# Ajouter des titres et des étiquettes
plt.title("Évolution des effectifs étudiants entre 2003-2023", fontsize=14)
plt.xlabel("Année", fontsize=12)
plt.ylabel("Effectif", fontsize=12)

# Améliorer la lisibilité des années (rotation des étiquettes)
plt.xticks(df['annee'], rotation=45)

# Afficher la grille
plt.grid(axis='y', linestyle='--', alpha=0.7)

# Afficher le graphique
plt.tight_layout()  # Ajuster automatiquement les marges
plt.show()
*/



#Graphiques en barres
/*
import numpy as np
import matplotlib.pyplot as plt
import pandas as pd
import sys

#df = pd.DataFrame()

if len(sys.argv) < 2:
    #df = pd.read_csv('Evolution_effectifs_regions_Hors_IDF.csv')
    df = pd.read_csv('Evolution_Comparee_effectifs_regions_IDF_Hors_IDF.csv')
else:
    df = pd.read_csv(sys.argv[1])

# Vérification des données
print(df.head())
df.set_index("Région").T.plot(figsize=(10,6))
plt.title('Comparaison de l évolution des effectifs par région entre 2001 et 2023')
plt.xlabel('Année')
plt.ylabel('Effectifs')
plt.legend(title = 'Région')
plt.grid(True,linestyle = '--')
plt.xticks(rotation = 45)
plt.tight_layout()
plt.show()

*/


# Cartes Régions 
/*
import numpy as np
import matplotlib.pyplot as plt
import geopandas as gpd
import descartes
import csv
import sys

#df = pd.DataFrame()

if len(sys.argv) < 2:
    csv_file = 'ra.csv'
else:
    csv_file = sys.argv[1]


regions_france = gpd.read_file('/Users/charles/Desktop/Nanterre/2024-2025/s1/Bases_de_donnees_avances/Projet/Carte_regions_python/regions-version-simplifiee.geojson')
valeurs_regions = {}
with open(csv_file) as valeurs_regions_csv:
    reader = csv.reader(valeurs_regions_csv)
    next(reader) # passe la 1° ligne du csv qui contient les noms des colonnes
    for row in reader:
        valeurs_regions[row[0]]=float(row[1])

# Ajouter les valeurs au GeoDataFrame
regions_france['valeur'] = regions_france['nom'].map(valeurs_regions)


# Vérifier et re-projeter dans le système Lambert-93 (EPSG:2154)
if regions_france.crs is None or regions_france.crs.to_string() != "EPSG:2154":
    regions_france = regions_france.to_crs(epsg=2154)

# Afficher la carte
fig, ax = plt.subplots(1, 1, figsize=(10, 10))
regions_france.plot(column='valeur', cmap='OrRd', linewidth=0.8, ax=ax, edgecolor='0.8', legend=True)
'''
regions_france.plot(ax=ax, color='white', edgecolor='black')

# Dessiner des cercles proportionnels aux valeurs
for idx, row in regions_france.iterrows():
    center = row['geometry'].centroid
    radius = np.sqrt(row['valeur']) *70  # Ajuste le rayon en fonction des valeurs
    circle = plt.Circle((center.x, center.y), radius, color='blue', alpha=0.5)
    ax.add_patch(circle)

# Fixer le rapport d'aspect
ax.set_aspect('equal')
'''
ax.set_title('Carte des effectifs étudiants par régions en 2023')
plt.show()

*/

# Travail supplémentaire - Procedure SQL : 

#Évolution comparée des effectifs de l'Île_de_France  avec les autres régions entre  2001 à 2023 ; cas hors Île-de-France
Select
SUM(IF(rentree_universitaire = 2001,effectif,0)) as '2001',
SUM(IF(rentree_universitaire = 2002,effectif,0)) as '2002',
SUM(IF(rentree_universitaire = 2003,effectif,0)) as '2003',
SUM(IF(rentree_universitaire = 2004,effectif,0)) as '2004',
SUM(IF(rentree_universitaire = 2005,effectif,0)) as '2005',
SUM(IF(rentree_universitaire = 2006,effectif,0)) as '2006',
SUM(IF(rentree_universitaire = 2007,effectif,0)) as '2007',
SUM(IF(rentree_universitaire = 2008,effectif,0)) as '2008',
SUM(IF(rentree_universitaire = 2009,effectif,0)) as '2009',
SUM(IF(rentree_universitaire = 2010,effectif,0)) as '2010',
SUM(IF(rentree_universitaire = 2011,effectif,0)) as '2011',
SUM(IF(rentree_universitaire = 2012,effectif,0)) as '2012',
SUM(IF(rentree_universitaire = 2013,effectif,0)) as '2013',
SUM(IF(rentree_universitaire = 2014,effectif,0)) as '2014',
SUM(IF(rentree_universitaire = 2015,effectif,0)) as '2015',
SUM(IF(rentree_universitaire = 2016,effectif,0)) as '2016',
SUM(IF(rentree_universitaire = 2017,effectif,0)) as '2017',
SUM(IF(rentree_universitaire = 2018,effectif,0)) as '2018',
SUM(IF(rentree_universitaire = 2019,effectif,0)) as '2019',
SUM(IF(rentree_universitaire = 2020,effectif,0)) as '2020',
SUM(IF(rentree_universitaire = 2021,effectif,0)) as '2021',
SUM(IF(rentree_universitaire = 2022,effectif,0)) as '2022',
SUM(IF(rentree_universitaire = 2023,effectif,0)) as '2023'
from v_etudiants
where reg_ref <> 'R11';


# Évolution comparée des effectifs de l'Île_de_France  avec les autres régions entre  2001 à 2023 ; cas en Île-de-France 
Select
SUM(IF(rentree_universitaire = 2001,effectif,0)) as '2001',
SUM(IF(rentree_universitaire = 2002,effectif,0)) as '2002',
SUM(IF(rentree_universitaire = 2003,effectif,0)) as '2003',
SUM(IF(rentree_universitaire = 2004,effectif,0)) as '2004',
SUM(IF(rentree_universitaire = 2005,effectif,0)) as '2005',
SUM(IF(rentree_universitaire = 2006,effectif,0)) as '2006',
SUM(IF(rentree_universitaire = 2007,effectif,0)) as '2007',
SUM(IF(rentree_universitaire = 2008,effectif,0)) as '2008',
SUM(IF(rentree_universitaire = 2009,effectif,0)) as '2009',
SUM(IF(rentree_universitaire = 2010,effectif,0)) as '2010',
SUM(IF(rentree_universitaire = 2011,effectif,0)) as '2011',
SUM(IF(rentree_universitaire = 2012,effectif,0)) as '2012',
SUM(IF(rentree_universitaire = 2013,effectif,0)) as '2013',
SUM(IF(rentree_universitaire = 2014,effectif,0)) as '2014',
SUM(IF(rentree_universitaire = 2015,effectif,0)) as '2015',
SUM(IF(rentree_universitaire = 2016,effectif,0)) as '2016',
SUM(IF(rentree_universitaire = 2017,effectif,0)) as '2017',
SUM(IF(rentree_universitaire = 2018,effectif,0)) as '2018',
SUM(IF(rentree_universitaire = 2019,effectif,0)) as '2019',
SUM(IF(rentree_universitaire = 2020,effectif,0)) as '2020',
SUM(IF(rentree_universitaire = 2021,effectif,0)) as '2021',
SUM(IF(rentree_universitaire = 2022,effectif,0)) as '2022',
SUM(IF(rentree_universitaire = 2023,effectif,0)) as '2023'
from v_etudiants
where reg_ref = 'R11';

DELIMITER $$
CREATE  PROCEDURE EvolutionEffectifDepartement(in departement_id VARCHAR(10))
	BEGIN
		SELECT 
			rentree_universitaire AS annee, 
			SUM(effectif) AS effectif
		FROM 
			v_etudiants
		WHERE 
			dep_ref = departement_id
		GROUP BY 
			rentree_universitaire
		ORDER BY 
			rentree_universitaire;
	END $$
DELIMITER ;


DELIMITER $$
CREATE  PROCEDURE EvolutionEffectifRegion(in region_id VARCHAR(10))
	BEGIN
		SELECT 
			rentree_universitaire AS annee, 
			SUM(effectif) AS effectif
		FROM 
			v_etudiants
		WHERE 
			reg_ref = region_id
		GROUP BY 
			rentree_universitaire
		ORDER BY 
			rentree_universitaire;
	END $$
DELIMITER ;


CALL EvolutionEffectifRegion('R53');








