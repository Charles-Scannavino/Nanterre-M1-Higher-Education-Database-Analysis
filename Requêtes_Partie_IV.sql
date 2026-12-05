# Requêtes avec sous-requêtes : 
# Liste des types de formations existantes de la région Bretagne en 2023
Select SUM(IF(sexe = 1,effectif,0)) as 'Effectifs garçons' , SUM(IF(sexe = 2,effectif,0)) as 'Effectifs filles'
FROM effectif_etudiants
WHERE rentree_universitaire like '2020' and CAST(substring(uucr_id,3,2) as unsigned) in 
(select CAST(substring(numero,3,2)as unsigned)
from departements 
where region_ref LIKE 'R53');

# Requête simple  :
# afficher le nombre  d'étudiants en écoles de commerces en 2023
Select sum(effectif) as 'Effectifs'
from effectif_etudiants
where rentree_universitaire like '2023' and formations_etablissements_ref like 'EC_COM';
# effectifs = 375613

# Partie 4  Requête avec jointures  :
# afficher le nombre  d'étudiants par types de formation en 2023
Select f.intitule as 'Groupement de formations', sum(effectif) as Effectifs
from effectif_etudiants left join formations_etablissements as f ON formations_etablissements_ref = f.sigle
where rentree_universitaire like '2023'
group by f.intitule
order by Effectifs DESC;



# Partie 5  Requête agrégée  :
# afficher le nombre  d'étudiants par types de formation en 2023
Select formations_etablissements_ref as 'Groupement de formations', sum(effectif) as Effectifs
from effectif_etudiants
where rentree_universitaire like '2023'
group by formations_etablissements_ref
order by Effectifs DESC;


# Effectifs par département :
SELECT departements.numero, departements.intitule, SUM(etudiants.effectif) AS total_effectif
FROM effectif_etudiants
JOIN communes ON etudiants.commune_ref = communes.id
JOIN departements ON communes.departement_ref = departements.numero
GROUP BY departements.numero, departements.intitule;

# Étudiants dans un type spécifique d’établissement :
SELECT etudiants.id, formations_etablissements.intitule, etudiants.effectif
FROM effectif_etudiants
JOIN formations_etablissements ON etudiants.formations_etablissements_ref = formations_etablissements.sigle
WHERE formations_etablissements.intitule LIKE '%ingénieur%' and rentree_universitaire = 2023;


# Pour chaque commune et unité urbaine, on a l'effectif étudiants par groupe de formation(15), par type(publics ou privés)
#et par genre(1,2) et par année.
#Par exemple pour l'annéee 2023 à Angers il y a 70 lignes


# Évolution comparée des effectifs des régions hors Île_de_France de 2001 à 2023
Select region,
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
where reg_ref <> 'R11'
group by region
order by region;



# Évolution comparée des effectifs de l'Île_de_France  avec les autres régions entre  2001 à 2023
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






# Évolution comparée des effectifs de l'Île_de_France  avec les autres régions entre  2001 à 2023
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