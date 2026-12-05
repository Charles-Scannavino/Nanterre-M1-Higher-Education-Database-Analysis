select rentree_universitaire, sum(effectif) as "effectif"
from effectif_etudiants
group by rentree_universitaire
order by rentree_universitaire;


create view V_etudiants as 

select e.id,e.rentree_universitaire,e.niveau_geographique,e.commune_ref,c.nom as 'commune',
d.numero as 'dep_ref', d.intitule as 'departement',
r.numero as 'reg_ref', r.intitule as 'region',
e.formations_etablissements_ref as 'formation_ref',f.intitule as 'formation',e.secteur_de_l_etablissement,e.sexe,
e.effectif,e.effectifhdccpge,e.effectif_dut,e.effectif_ing,e.effectif_form_ens,
e.effectif_apprentis_en_sts,e.geo_id,e.uucr_id

from effectif_etudiants as e 
left join communes as c  
on e.commune_ref = c.id 

left join departements as d
on c.departement_ref = d.numero

left join regions_administratives as r
on d.region_ref = r.numero

left join formations_etablissements as f
on e.formations_etablissements_ref = f.sigle








