-- Read-only diagnostics; run after restoring the dump into an isolated database.
-- Select the intended database in your MySQL client first.
SELECT DATABASE() AS selected_database;
SELECT TABLE_NAME, TABLE_TYPE
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = DATABASE()
ORDER BY TABLE_NAME;

SELECT TABLE_NAME, CONSTRAINT_NAME, REFERENCED_TABLE_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = DATABASE()
  AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME, CONSTRAINT_NAME;

SELECT COUNT(*) AS enrollment_rows FROM effectif_etudiants;
SELECT rentree_universitaire, niveau_geographique, COUNT(*) AS row_count
FROM effectif_etudiants
GROUP BY rentree_universitaire, niveau_geographique
ORDER BY rentree_universitaire, niveau_geographique;
