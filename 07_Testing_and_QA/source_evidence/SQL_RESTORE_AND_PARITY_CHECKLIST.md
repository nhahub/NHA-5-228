# SQL Acceptance Checklist — Curated v3 (16 November 2026)

## Current authoritative files

- `sql/Create_Database_Tables.sql` — current 13-table schema.
- `sql/Data_Quality_Checks.sql` — data-quality and reconciliation checks.
- `sql/Analysis_Queries_and_Views.sql` — 11 views and FQ1–FQ9 queries.
- `sql/import_package_v3/` — exact original schema, explicit 13-table INSERT script, verification script and instructions. Retained for reproducibility.
- `sql/backup/egypt_water_sustainability_curated_v3_FINAL_backup_2026-11-16_171326.sql` — latest final database dump.
- `sql/backup/README.md` — backup contents and restore cautions.
- `sql/SQL_LIVE_VALIDATION_REPORT_2026-11-16.md` — live Workbench evidence plus the static backup/parity addendum.

Superseded pre-curated, pre-2018 and pre-live-v3 SQL archives and the older 10-view dump were removed from the delivery copy to prevent selecting outdated scripts. The exact v3 re-import package and latest backup are retained.

## Verified checks

| Check | Result |
|---|---:|
| Base tables in final dump | 13 |
| Insert statements | 13 |
| Inserted records | 483 |
| Unique final views | 11 |
| Table schemas matching approved CSV headers/order | 13/13 |
| SQL dump data matching approved CSVs row-for-row | 13/13 (483/483 records) |
| Core fact rows | 189 |
| Governorates / reference years | 27 / 7 |
| Core rows per year | 27 for each year, 2018–2024 |
| Comparable reported-water YoY rows | 162 |
| Duplicate primary keys | 0 in all 12 tables that declare a primary key |
| Irrigation natural-key duplicates | 0 across 19 rows |
| Unmatched governorate/year references in checked facts | 0 |

The irrigation table `fact_capmas_water_delivery_efficiency_2020` does not declare a primary key. Its natural key `(reference_year, measure_type, crop_group, crop_or_system, irrigation_system)` is unique across all 19 rows.

## Live MySQL Workbench evidence

Based on the Workbench result grids supplied for this project:

- The v3 database was populated with 13 tables / 483 rows using the explicit INSERT workflow.
- Data Quality Checks passed.
- FQ1–FQ9 original queries were executed and key results were compared with the approved Python EDA outputs.
- Core panel: 189 rows, 27 governorates, 7 years, 0 duplicate governorate-year keys.
- Same-regime reported-water YoY: 162 valid rows; 27 FY2021/22 rows blocked; 27 valid FY2017/18 reference comparisons.
- HCWW calculated per-capita coverage: 189/189 for each of the three measures.
- WASH 2021: 27 listed / 26 included; WASH–SDG6 matched: 26; SDG6 available: 26.
- Treated sewage: 6 fiscal years; drainage reuse: 6 years (2018–2023); irrigation snapshot: 19 rows.

## Backup/parity audit boundary

The final dump has passed a static offline inspection and its 483 table records match the 13 approved `data/analysis_ready/` CSVs exactly after normalizing SQL NULL/blank and numeric formatting. The dump contains all 11 current view definitions, including `vw_annual_median_analysis_unit_gap_rate`.

A live restore of the dump into a separate MySQL test schema has **not** been performed here. The backup also does not prove that every newly added analytical SELECT query was rerun and its result grid compared in Workbench. The added analysis-unit median output, FQ1 per-resident/analysis-unit result grids, FQ8 caution columns and the combined provider/Core check should still receive a final live result review if strict Workbench evidence is required.

## Safe operating instructions

1. Do not rerun `sql/import_package_v3/sql/02_Import_All_13_Tables_v3.sql` against the already-populated v3 database; the primary keys are already present.
2. Do not use the Table Data Import Wizard for the curated CSVs. A previous attempt omitted eight governorates with NULL climate-normal fields. Use the preserved explicit INSERT package only when building a separate empty database.
3. Never restore the final dump over the live database. It contains `DROP TABLE` and `DROP VIEW` statements.
4. For a restore test, create/select a separate empty test schema first. The dump has no `CREATE DATABASE`/`USE` statement and its views use the `root@localhost` definer; verify account permissions/definers before restoring.
5. Power BI should connect to the existing `egypt_water_sustainability_curated_v3` database, or use the approved CSVs under `data/analysis_ready/`. Do not import the `.sql` dump into Power BI.

## Methodological restrictions

- Do not fill the 27 FY2021/22 reported-water YoY values.
- Do not mix HCWW governorate values with all-provider national totals.
- Do not add treated sewage to agricultural drainage reuse.
- Use only the 2021 WASH cross-section in the active model; do not claim an annual WASH trend.
- Use the CAPMAS 2020 irrigation snapshot, not the raw-only 2019–2023 visualization extract.
- The 23 `company_cluster` labels are current analytical groupings, not verified historical utility-company boundaries.
- FQ7 is the exploratory union of the 75th-percentile gap-volume and gap-rate screens; the source-review flag is carried for context and is not a selection criterion.
- FQ8 compares 2022 and 2024 within the consumed-water regime; retain 2022/2023 source-review and outlier context, especially for Matrouh.
