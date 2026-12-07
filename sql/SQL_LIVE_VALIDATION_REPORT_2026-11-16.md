# SQL Live Validation & Python Parity Review

**Project:** Egypt Water Sustainability Analytics  
**Review date:** 16 November 2026  
**Active MySQL database:** `egypt_water_sustainability_curated_v3`  
**Reference package:** `Egypt_Water_Sustainability_Final_2018_2024.zip`

## 1. What was compared

The uploaded `Analysis_Queries_and_Views(1).sql` was compared with the package's existing `sql/Analysis_Queries_and_Views.sql`. The two files were byte-for-byte identical before this integration update (11,678 bytes). The package already contained a curated SQL folder; this update makes its active scripts reflect the live v3 database and the SQL work completed in MySQL Workbench.

The uploaded `SQL_Reimport_Fix_Package_v2.zip` was inspected. It contains `01_Create_Database_Tables_v3.sql`, `02_Import_All_13_Tables_v3.sql` and `03_Verify_Import_v3.sql`. The Workbench tabs and subsequent 13-table / 483-row verification are consistent with this exact workflow. The package is now preserved unchanged under `sql/import_package_v3/`. The active `sql/Create_Database_Tables.sql` is aligned to the package's schema script. The schema definitions were checked against the 13 CSVs in `data/analysis_ready/`; all table definitions match their CSV headers, including column names and order.

## 2. Live import and Data Quality results

The Workbench result grids supplied for this project show the following:

| Check | Observed result |
|---|---:|
| Imported tables | 13 |
| Imported records | 483 |
| Core fact rows | 189 |
| Governorates | 27 |
| Reference years | 7 (2018–2024) |
| Duplicate governorate-year keys | 0 |
| Core rows per year | 27 |
| HCWW produced per-capita coverage | 189/189 |
| HCWW reported per-capita coverage | 189/189 |
| HCWW gap per-capita coverage | 189/189 |
| Valid same-regime reported-water YoY | 162 |
| Blocked FY2021/22 comparisons | 27 |
| Valid FY2017/18 reference comparisons | 27 |
| Invalid FY2021/22 YoY values | 0 |
| WASH 2021 | 27 listed / 26 included |
| WASH–SDG6 matched governorates | 26 |
| SDG6 scores available | 26 |
| Treated sewage observations | 6 |
| Active drainage-reuse observations | 6 (2018–2023) |
| CAPMAS irrigation snapshot rows | 19 |

The additional completeness checks also returned 27/27 available FY2024 population-growth values, 27/27 gap-rate values, and 27 non-NULL gap rates with zero NULL values in each year from 2018 through 2024.

## 3. FQ1–FQ9 results checked against the approved Python outputs

| Question | Approved Python result / expected result | Workbench review |
|---|---|---|
| FQ1 | Cairo is highest by 2024 production (1,701.6 MCM) and accounting gap (398.2 MCM). EDA also contains the 2024 per-resident gap top 10 and 23 analytical-unit gap-rate ranking. | Main production/gap queries executed; added SQL queries now cover the per-resident and analysis-unit outputs as well. |
| FQ2 | Weighted gap rates, 2018–2024: 29.7472%, 28.6830%, 28.4342%, 27.8773%, 26.3119%, 25.9513%, 25.5205%. Governorate medians: 29.8834%, 29.9956%, 29.6798%, 27.6577%, 26.9722%, 26.7990%, 26.3014%. Analysis-unit medians are a separate series. | Weighted and governorate-median results match the supplied grids. The updated SQL adds the 23-group analysis-unit median view to reproduce the second EDA median series. |
| FQ3 | FY2024 Spearman rho = 0.124542; weak descriptive association, not causation. | Matches the Workbench result. |
| FQ4 | CAPMAS 2020 snapshot: 11 crop-level rows + 8 irrigation-system rows = 19. | Matches the Workbench result grids. |
| FQ5 | 2021 WASH: 27 listed / 26 included; SDG6 2023: 26/27 available; matched WASH–SDG6 rows: 26. | Counts and displayed rows match the Workbench grids. |
| FQ6 | Treated sewage: 6 national fiscal years; drainage reuse: 6 national years (2018–2023); 3 regional Delta rows plus a separate source total. | Matches the Workbench result grids. |
| FQ7 | 75th-percentile cutoffs: 109.9 MCM and 32.0039%; shortlist: 14 governorates (7 high-volume + 7 high-rate, no overlap). | The Workbench cutoffs and shortlist logic match the approved EDA CSV. |
| FQ8 | 15 governorates' gap rates fell and 12 rose between 2022 and 2024. | The displayed direction values match; updated SQL also returns the 2022/2023 source-review and outlier flags for interpretation. |
| FQ9 | HCWW share of FY2023/24 all-provider production = 81.2731%. | Matches the Workbench provider result and approved provider CSV. |

### Reporting-regime safeguard for FQ2

The national weighted gap-rate series crosses a definition break: 2018–2021 uses Sold Water, while 2022–2024 uses Consumed Water. The updated SQL views now expose `water_reporting_regime` so the 2021–2022 transition is not mistaken for a like-for-like improvement.

### FQ7 shortlist rule

The approved EDA notebook selects the union of the 75th-percentile gap-volume and gap-rate screens. The `source_review_flag` is retained as context in the output, but it is not a selection condition in the approved EDA code. The updated SQL preserves that same rule; all 27 FY2024 Core `source_review_flag` values are 0.

### FQ8 interpretation safeguard

The 2022 and 2024 endpoint rates are both on the Consumed Water basis. The updated SQL also exposes `source_review_in_2022`, `source_review_in_2023` and `yoy_outlier_in_2023`. Matrouh's 2022/2023 source-confirmed rebound should be reviewed before making a performance claim.

## 4. FQ9 provider/Core difference — already documented, not an error

The difference raised during SQL review is explicitly recorded in `docs/qa/source_reconciliation_report.json`:

| Measure | Governorate Core sum | Official HCWW provider row |
|---|---:|---:|
| Produced water | 9,404.6 MCM | 9,404.6 MCM |
| Reported / consumed water | 7,004.5 MCM | 6,987.6 MCM |
| Accounting gap | 2,400.1 MCM | 2,417.0 MCM |
| Gap rate | 25.5205% | 25.7000% |

The difference is **+16.9 MCM** in the provider-level gap relative to the governorate Core gap. The source-reconciliation decision is to record this as a reporting/aggregation discrepancy and use the official provider-level total for the national provider KPI. Do not overwrite either value or force the two data grains to agree.

## 5. SQL package updates made

- Active schema script now matches `import_package_v3/01_Create_Database_Tables_v3.sql`.
- The exact v3 explicit INSERT import script and post-import verification script are preserved under `sql/import_package_v3/`.
- The original v3 import package is retained as project evidence; do not rerun its INSERT script against the already-populated live database.
- The Data Quality alias `rows` was changed to `row_count` to avoid the MySQL syntax error encountered in Workbench.
- The QA script includes the FY2024 FQ3 completeness test, annual gap-rate completeness test and a combined display of the documented +16.9 MCM provider/Core difference.
- FQ2 weighted and median views expose the reporting regime; a separate analysis-unit median view reproduces the 23-group EDA median.
- FQ1 includes the 2024 HCWW gap-per-resident top 10 and analytical-unit gap-rate ranking.
- FQ8 includes the source-review and outlier context fields.
- FQ9 displays `consumed_mcm` and documents the provider/Core reporting difference.
- The original pre-live-v3 SQL scripts were copied to `sql/archive/pre_live_v3/`. No raw source files, analysis-ready CSVs or Python notebooks were changed.

## 6. Remaining actions

The original FQ1–FQ9 SQL queries and Data Quality checks were executed in Workbench. The following additions in the updated package have not yet been rerun and should be validated once:

1. Re-run `sql/Analysis_Queries_and_Views.sql` to create the added analysis-unit median view and display the added FQ1/FQ8 outputs.
2. Run the new combined provider/Core reconciliation query at the end of `sql/Data_Quality_Checks.sql`. The underlying Core and provider figures were already checked separately.
3. Export relevant Workbench result grids to CSV for a complete row-by-row SQL–Python parity pack.
4. Create a fresh backup of `egypt_water_sustainability_curated_v3`.
5. Complete Power BI and final team sign-off.

**Current handoff status:** SQL import and original analysis execution are complete; key-result parity is reviewed; updated parity additions, row-level exports, SQL backup and Power BI remain.

## Provenance of the live v3 import

The uploaded `SQL_Reimport_Fix_Package_v2.zip` has been included unchanged under `sql/import_package_v3/`. It contains the v3 schema script, the explicit INSERT script for all 13 tables, the verification script, and its README. The MySQL Workbench tabs shown during the project and the resulting 13-table / 483-row checks are consistent with use of this package. The active `sql/Create_Database_Tables.sql` is byte-for-byte identical to the package's schema script.

Do not rerun the explicit INSERT script against the already-populated v3 database; it is retained as the reproducible record of the import, not as the next action.


## 7. Fresh final backup and offline row-level parity addendum — 16 November 2026, 17:13

A later MySQL 8.0.46 dump is now included at:

`sql/backup/egypt_water_sustainability_curated_v3_FINAL_backup_2026-11-16_171326.sql`

Static audit results:

- 13 base tables and 13 INSERT blocks.
- 483 inserted records across all 13 tables.
- 11 unique final views; their names match all 11 active `CREATE VIEW` declarations in `sql/Analysis_Queries_and_Views.sql`, including `vw_annual_median_analysis_unit_gap_rate`.
- All 13 table schemas match the approved `data/analysis_ready/` CSV headers and column order.
- All 483 SQL dump records match the approved CSVs row-for-row after normalizing SQL `NULL`, CSV blank cells and numeric formatting.
- No duplicate primary keys in the 12 tables that declare a primary key. The irrigation snapshot table has no declared primary key; its five-column natural key is unique across all 19 rows.
- No unmatched governorate/year references were found in the checked Core, YoY, WASH or SDG6 facts.
- The ZIP CRC test passed.

The older 16:51 dump had the same 483 base-table records but only 10 unique final views. It has been removed from the delivery copy. Superseded pre-curated, pre-2018-scope and pre-live-v3 SQL archive files have also been removed to avoid accidental use; the exact v3 import package is retained.

This addendum supersedes the earlier statement that a fresh backup and base-table row-level parity were pending. The remaining limits are:

1. A runtime restore of the final dump in a separate MySQL test schema has not been performed in this handoff.
2. Static table parity does not prove that every newly added analytical SELECT query was rerun and its result grid compared in Workbench. The updated 11-view definitions are present in the dump; the added analysis-unit median result, FQ1 per-resident/analysis-unit result grids, FQ8 caution columns and combined provider/Core QA result should receive a final live result review if strict Workbench evidence is required.
3. Power BI and team sign-off remain the next project stage.

The dump contains `DROP TABLE` / `DROP VIEW` statements and view definitions using the `root@localhost` definer. Do not restore it over the active database. For a restore test, create/select a separate empty schema and verify the restoring account's permissions and view definers first.

The machine-readable audit is recorded in `docs/qa/SQL_BACKUP_OFFLINE_AUDIT.json`; the user-facing cleanup record is `docs/qa/PROJECT_CLEANUP_AND_HANDOFF_2026-11-16.md`.
