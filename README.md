# Higher Education Database Analysis

Relational database design, SQL-based analytics and regional visualization of student enrollment in French higher education (2001–2023).

## Academic context

- **Author:** Charles Scannavino
- **Institution:** Université Paris Nanterre
- **Program:** Master 1 — CMI, Data Science for Social Sciences (D3S)
- **Course:** Advanced Databases (Bases de données avancées), Semester 1
- **Academic year:** 2024–2025
- **Original project submission:** December 2024

## Project overview

The project explores how higher education enrollment is distributed across metropolitan France, including Corsica, and how it changes over time. It transforms a public statistical dataset into a relational database, develops SQL queries and stored procedures, and complements the database analysis with regional maps and charts.

The analytical questions include enrollment by geographic area, institution or program category, public/private sector, sex and academic entry year; regional differences; and trends in Île-de-France compared with other regions.

## Data and scope

The original working notes identify the French Ministry of Higher Education and Research's regional atlas of student enrollment as the source:

[Regional atlas — aggregable student enrollment data](https://data.enseignementsup-recherche.gouv.fr/explore/dataset/fr-esr-atlas_regional-effectifs-d-etudiants-inscrits_agregeables/information/?disjunctive.rgp_formations_ou_etablissements)

The SQL queries cover academic entry years 2001–2023. The working notes restrict the geographic scope to metropolitan France, including Corsica. Observations represent aggregate enrollment counts, not individual student records. The geographic reference data and GeoJSON support regional comparisons and visualization.

Original CSV exports are retained for archival purposes; multiple versions should not be combined indiscriminately. Consult the source documentation for definitions, geographic coverage and aggregation rules.

## Relational database design

The reviewed MySQL 8.0.26 development dump uses InnoDB, primary and foreign keys, auto-increment identifiers, and indexes. Its five principal tables are:

| Table | Role |
| --- | --- |
| `effectif_etudiants` | Enrollment counts by year, geographic level, program group, sector and sex |
| `communes` | Municipality and urban-unit references |
| `departements` | Department lookup and regional reference |
| `regions_administratives` | Administrative region lookup |
| `formations_etablissements` | Program and institution categories |

The reference hierarchy is `regions_administratives` → `departements` → `communes` → `effectif_etudiants`; program categories also link to the enrollment table. The reviewed reference dump contains 13 metropolitan regions and 15 program/institution categories.

The `v_etudiants` analytical view joins enrollment records to geographic and program labels using left joins. The stored procedures `EvolutionEffectifDepartement` and `EvolutionEffectifRegion` return annual enrollment totals for a selected department or region.

## Analytical workflow

1. Import the original statistical CSV into a staging table.
2. Remove redundant columns and separate detailed records from pre-aggregated totals, following the original working notes.
3. Build geographic and program reference tables, establish relationships and prepare the analytical view.
4. Explore enrollment through joins, subqueries, conditional aggregation, grouping and sorting.
5. Compare time series across regions, including Île-de-France versus other metropolitan regions.
6. Use the original Python scripts, CSV extracts and GeoJSON for regional mapping and charts.

The project also includes exploratory data manipulation queries (INSERT, UPDATE and cleaning statements). These are academic examples, not migrations to run blindly.

## Repository structure

```text
README.md
.gitignore
Version_final/
    dump.sql
    queries.sql
    report.pdf
    report.docx
    ProjetBD (2).pdf
Procedure.sql
Script_Nettoyage.sql
Untitled_2.sql
Requettes.sql
Requêtes_Partie_IV.sql
Carte_regions_python/      # Python scripts, CSV extracts, maps, charts and GeoJSON
Data/                      # original statistical CSVs and geographic references
```

The original submitted SQL dump, query list and reports are retained under simplified filenames, without the university identifier in their filenames. The original source files are not changed. The unrelated SARIMA document, earlier COVID-19 project, redundant development dumps and personal photos are outside the intended publication scope.

## Reproduction notes

The historical SQL dialect is MySQL 8.0.26. Use a disposable local database named `M1_ProjetDataBase`, never a production database. Review `Version_final/dump.sql` and `Version_final/queries.sql` before running them. The reviewed development dump contains `DROP TABLE` statements and reference-table data but no enrollment fact-table inserts. The complete historical import and final dump have not been tested; loading the source data may require reconstructing the original cleaning and mapping steps.

For example, after loading compatible data and creating the analytical view, this read-only query summarizes annual enrollment in Brittany:

```sql
SELECT rentree_universitaire AS academic_entry_year,
       SUM(effectif) AS enrollment
FROM v_etudiants
WHERE reg_ref = 'R53'
GROUP BY rentree_universitaire
ORDER BY rentree_universitaire;
```

Inspect the Python scripts for their actual imports and file paths before running them. No dependency versions or automated installation procedure have been verified. This is a preserved academic project, not a fully tested deployment package.

## Technical considerations and limitations

- Historical draft queries contain references to earlier column/table names and some inconsistent aliases; the final query list should be preferred after inspection.
- Commune and urban-unit records may overlap. Verify the source's aggregation rules before interpreting sums as national totals.
- A draft query records 375,613 as a 2023 business-school enrollment result; this is an unverified historical query comment, not an independently reproduced national estimate.
- The supplied partial SQL export `etudiants.sql` contains 50,000 rows with an empty target table name. It is not a standalone executable import and is intentionally excluded from the selected repository files.
- The final report, final dump, final query list, assignment PDF, raw CSVs and Python scripts were identified from the local inventory but were not available during this README review. Their exact contents, results and end-to-end execution remain unverified.

## Technologies and skills

MySQL · SQL · Relational database design · Primary and foreign keys · Indexing · Views · Stored procedures · Data cleaning · Conditional aggregation · Python · CSV · GeoJSON · Regional data visualization

## Attribution

This repository documents an academic project from 2024. Source data and assignment materials retain their respective attribution and applicable rights; no blanket license is asserted for third-party content. See the original data source linked above.

## Architecture and portable reproduction

See the [architecture and reproduction guide](docs/ARCHITECTURE.md), [Python dependencies](requirements.txt), [portable visualization CLI](scripts/visualize.py) and [read-only SQL diagnostics](sql/check_schema.sql). The final dump was inspected and contains no enrollment fact-table inserts; its full reconstruction is not validated. Historical files remain in place.
