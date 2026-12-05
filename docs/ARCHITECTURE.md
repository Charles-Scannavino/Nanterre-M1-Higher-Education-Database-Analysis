# Architecture and reproduction guide

This maintenance layer preserves the original 2024 archive while defining explicit responsibilities and a portable plotting entry point.

| Layer | Location | Responsibility |
|---|---|---|
| Raw/reference data | `Data/` | Statistical CSV versions and geographic reference files |
| Relational schema | `Version_final/dump.sql` | MySQL 8.0.26 tables, keys, reference rows |
| Analytical SQL | `Version_final/queries.sql`, `Procedure.sql`, `Untitled_2.sql` | Query examples, view and stored procedures |
| Historical development | `Script_Nettoyage.sql`, `Requettes.sql`, `Requêtes_Partie_IV.sql` | Drafts and cleaning experiments |
| Visualization | `Carte_regions_python/` | Original Python scripts, extracts, GeoJSON, figures |
| Portable plotting | `scripts/visualize.py`, `requirements.txt` | New CLI entry point; no legacy absolute paths |
| Validation | `sql/check_schema.sql` | Read-only schema and row-count checks |
| Deliverables | `Version_final/` | Historical report and assignment |

Raw CSV -> staging/cleaning (historical steps) -> relational schema -> query/view -> archived CSV extracts -> regional plots.

## Database audit

The final dump contains five CREATE TABLE definitions and reference inserts for regions, departments, communes and formations, but **no INSERT for the enrollment fact table**. It is not a complete populated database backup. The final query file includes DML, definitions and Python snippets; do not execute it as one SQL script. The view and routines are present in the query files rather than the dump. Note the historical capitalization difference between `V_etudiants` and `v_etudiants`; MySQL behavior depends on platform configuration.

Use a disposable local MySQL database. Inspect the dump before importing it (it contains DROP TABLE statements). Then run the read-only `sql/check_schema.sql` to confirm table/view presence and the fact-table row count. The missing staging-to-fact load requires reconstruction and validation before claiming full reproduction. Avoid double-counting overlapping geography levels.

## Portable visualization (from the repository root)

```sh
python -m pip install -r requirements.txt
python scripts/visualize.py map --output ../education-map.png
python scripts/visualize.py trend --output ../education-trend.png
python scripts/visualize.py comparison --output ../education-comparison.png
```

Use a dedicated virtual environment. The portable CLI uses the published extracts and GeoJSON, independently of whether MySQL has been restored; optional `--input` accepts a compatible extract. It refuses to overwrite an existing output and reports unmatched geographic features. The map uses the values in `ra.csv`, not a newly recomputed national total. The historical plots are not changed. The new plots may differ visually from the originals.

## Further improvements

A validated ingestion pipeline, migrations and test fixtures belong in a separate future implementation. Confirm raw-data semantics, reconcile geography codes, normalize view naming, and pin dependency versions after a successful clean-environment run. No claim of end-to-end SQL restoration or scientific replication is made here.
