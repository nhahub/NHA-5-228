# SQL Re-import Fix Package v2

## Why this version
The Table Data Import Wizard reported only 19 rows for `dim_governorate`.
The approved CSV has 27 rows, including 8 rows whose climate-normal fields are
NULL. The wizard result indicates those rows were not loaded. Stop using the
CSV Table Data Import Wizard for these curated files.

This v2 package uses explicit SQL INSERT statements generated from the same
approved analysis_ready CSV files. Empty source cells and `\N` are written as
SQL `NULL`, so no row is dropped because a nullable numeric field is empty.

## Safety
- Does not change the original Python notebooks or analysis-ready CSVs.
- Does not change any analytical values or calculate/impute missing data.
- Does not delete or overwrite `egypt_water_sustainability_curated` or `_v2`.
- Creates a clean new schema named `egypt_water_sustainability_curated_v3`.
- Import is in a transaction. If an INSERT fails before COMMIT, the transaction can be rolled back.

## Exact steps
1. Do not import any more CSVs into `_v2`. Keep `_v2` as a failed test copy for now.
2. In MySQL Workbench, open and run `01_Create_Database_Tables_v3.sql`.
3. Open `02_Import_All_13_Tables_v3.sql`. Run the entire script (lightning bolt / Execute All).
4. If the script completes without an error, run `03_Verify_Import_v3.sql`.
5. Expected row counts:
   - dim_governorate: 27
   - dim_year: 7
   - fact_governorate_water_population: 189
   - fact_governorate_reported_yoy_comparable: 162
   - fact_wash_household_survey: 27
   - fact_sdg6_localization_2023: 27
   - fact_national_provider_2024: 4
   - fact_national_official_context_2024: 3
   - fact_national_treated_sewage_2018_2024: 6
   - fact_agricultural_drainage_reuse_national_2018_2023: 6
   - fact_agricultural_drainage_reuse_regions_2019_2020: 4
   - fact_capmas_water_delivery_efficiency_2020: 19
   - fact_all_provider_consumed_water_2020_2022: 2
   - Total across tables: 483

If the import script stops with an error, do not rerun it blindly. Send the exact error message first.
