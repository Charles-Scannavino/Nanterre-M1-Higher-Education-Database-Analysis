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





