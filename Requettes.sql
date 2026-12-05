#a. Interrogation simple (12 requêtes réparties)
#Requête simple : Nombre total d'étudiants par sexe


SELECT sexe, SUM(effectif) AS total_etudiants
FROM effectif_etudiants
GROUP BY sexe;
#Requête simple : Nombre d'étudiants par secteur

SELECT secteur, SUM(effectif) AS total_etudiants
FROM effectif_etudiants
GROUP BY secteur;
#Requête simple : Étudiants par région et par formation


SELECT geo_nom, rgp_formations_ou_etablissements, SUM(effectif) AS total_etudiants
FROM effectif_etudiants
GROUP BY geo_nom, rgp_formations_ou_etablissements;
#

SELECT SUM(effectif) AS total_public
FROM effectif_etudiants
WHERE secteur_de_l_etablissement = 'Public';
#Requête avec sous-requête : Total d'étudiants pour une région donnée


SELECT geo_nom, SUM(effectif) AS total_etudiants
FROM effectif_etudiants
WHERE geo_nom IN (
    SELECT geo_nom
    FROM table_nom
    WHERE reg_id = '10'
)
GROUP BY geo_nom;
#Requête avec jointure : Étudiants par département


SELECT d.geo_nom, d.dep_id, SUM(e.effectif) AS total_etudiants
FROM effectif_etudiants as  e
INNER JOIN departements d ON te.dep_id = d.dep_id
GROUP BY d.geo_nom, d.dep_id;
#Requête avec jointure et condition : Étudiants par sexe dans les DUT


SELECT sexe, SUM(effectif_dut) AS total_dut
FROM effectif_etudiants
WHERE secteur = 'DUT'
GROUP BY sexe;
#Requête avec tri : Top 5 des régions avec le plus d'étudiants


SELECT geo_nom, SUM(effectif) AS total_etudiants
FROM effectif_etudiants
GROUP BY geo_nom
ORDER BY total_etudiants DESC
LIMIT 5;
#Requête simple : Effectifs totaux par niveau géographique


SELECT niveau_geographique, SUM(effectif) AS total_etudiants
FROM effectif_etudiants
GROUP BY niveau_geographique;
#Requête avec sous-requête : Étudiants uniquement dans des académies spécifiques


SELECT aca_id, SUM(effectif) AS total_etudiants
FROM effectif_etudiants
WHERE aca_id IN (
    SELECT aca_id
    FROM academies
    WHERE nom LIKE '%Paris%'
)
GROUP BY aca_id;
#Requête avec jointure : Étudiants dans des formations spécifiques


SELECT f.nom_formation, SUM(t.effectif) AS total_etudiants
FROM effectif_etudiants t
INNER JOIN formations f ON t.rgp_formations_ou_etablissements = f.id_formation
WHERE f.type = 'Ingénieur'
GROUP BY f.nom_formation;
#Requête avec tri et condition : Nombre d'apprentis par sexe et par établissement


SELECT geo_nom, sexe, SUM(effectif_apprentis_en_sts) AS total_apprentis
FROM effectif_etudiants
WHERE rgp_formations_ou_etablissements = 'Apprentis'
GROUP BY geo_nom, sexe
ORDER BY total_apprentis DESC;
#b. Ajout de données (2 requêtes)
#Ajout d'un établissement avec ses effectifs


INSERT INTO effectif_etudiants (id, geo_nom, secteur, sexe, effectif)
VALUES (1001, 'Nouvelle Région', 'Public', 'Femme', 250);
#Ajout d'une nouvelle formation


INSERT INTO formations (id_formation, nom_formation, type)
VALUES (501, 'Master Data Science', 'Master');
#c. Mise à jour de données (2 requêtes)
#Mise à jour des effectifs d'un établissement


UPDATE effectif_etudiants
SET effectif = effectif + 100
WHERE geo_nom = 'Paris' AND secteur = 'Public';
#Changement de secteur pour certains établissements


UPDATE effectif_etudiants
SET secteur_de_l_etablissement = 'Privé'
WHERE secteur_de_l_etablissement = 'Public' AND geo_nom = 'Lyon';
