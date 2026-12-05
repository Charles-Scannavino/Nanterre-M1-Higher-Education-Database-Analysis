Select annee_universitaire, rentree, annee
From effectif_etudiants;
#Supprimer les 2 colonnes
ALTER TABLE effectif_etudiants Drop column annee_universitaire;
ALTER TABLE effectif_etudiants Drop column annee;

#Lister les résultats possibles de niveau_geographique
Select distinct niveau_geographique FROM effectif_etudiants;

Select  niveau_geographique, niveau_geo FROM effectif_etudiants;

Select geo_id, niveau_geographique, geo_nom FROM effectif_etudiants Where niveau_geographique like 'unité%';

Select * from effectif_etudiants where geo_nom like 'Angers' ORDER BY rentree_universitaire, niveau_geographique;

Select niveau_geographique, count(*) as nb FROM effectif_etudiants where rentree_universitaire = 2001   group by niveau_geographique order by nb desc;


Select * 
from effectif_etudiants 
where geo_id like 'D049' and rentree_universitaire = 2001 ;
#ORDER BY niveau_geographique, regroupement;

