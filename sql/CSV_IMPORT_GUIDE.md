# CSV Import Reference — curated v3

**Target database:** `egypt_water_sustainability_curated_v3`  
**Approved source layer:** `data/analysis_ready/` only  
**MySQL:** 8.0+

> **Important:** The live v3 database is already populated and validated at 13 tables / 483 rows. Do not re-import these CSVs into the current database. This file documents the approved mapping and the safe rebuild route.

## Approved CSV-to-table mapping

| # | CSV | Target table | Rows |
|---:|---|---|---:|
| 1 | `dimensions/dim_governorate.csv` | `dim_governorate` | 27 |
| 2 | `dimensions/dim_year.csv` | `dim_year` | 7 |
| 3 | `core/fact_governorate_water_population_2018_2024.csv` | `fact_governorate_water_population` | 189 |
| 4 | `core/fact_governorate_reported_water_yoy_comparable.csv` | `fact_governorate_reported_yoy_comparable` | 162 |
| 5 | `supplementary/fact_wash_household_survey_2021.csv` | `fact_wash_household_survey` | 27 |
| 6 | `supplementary/fact_sdg6_localization_2023.csv` | `fact_sdg6_localization_2023` | 27 |
| 7 | `supplementary/fact_national_provider_2024.csv` | `fact_national_provider_2024` | 4 |
| 8 | `supplementary/fact_national_official_context_2024.csv` | `fact_national_official_context_2024` | 3 |
| 9 | `supplementary/fact_national_treated_sewage_2018_2024.csv` | `fact_national_treated_sewage_2018_2024` | 6 |
| 10 | `supplementary/fact_agricultural_drainage_reuse_national_2018_2023.csv` | `fact_agricultural_drainage_reuse_national_2018_2023` | 6 |
| 11 | `supplementary/fact_agricultural_drainage_reuse_regions_2019_2020.csv` | `fact_agricultural_drainage_reuse_regions_2019_2020` | 4 |
| 12 | `supplementary/fact_capmas_water_delivery_efficiency_2020.csv` | `fact_capmas_water_delivery_efficiency_2020` | 19 |
| 13 | `supplementary/fact_all_provider_consumed_water_2020_2022.csv` | `fact_all_provider_consumed_water_2020_2022` | 2 |
| | **Total** | **13 tables** | **483** |

## Safe rebuild procedure

Only use this procedure when creating a separate, empty v3 database or restoring the project on a different machine:

1. Run `Create_Database_Tables.sql` to create/select the v3 schema.
2. Use the exact explicit INSERT script `import_package_v3/sql/02_Import_All_13_Tables_v3.sql`.
3. Run `import_package_v3/sql/03_Verify_Import_v3.sql`.
4. Run `Data_Quality_Checks.sql`.
5. Run `Analysis_Queries_and_Views.sql` to create the 11 views and return FQ1–FQ9 outputs.

**Do not use the Table Data Import Wizard** for these curated CSVs. A previous attempt loaded only 19 of 27 `dim_governorate` rows because rows with NULL climate-normal values were omitted. The retained explicit INSERT package preserves blank/NULL values correctly.

## Methodological safeguards

- Core contains 189 governorate-year rows; the comparable reported-water YoY fact contains 162 valid rows.
- Keep the 27 FY2021/22 reported-water YoY values `NULL`; this is the Sold Water → Consumed Water definition break.
- The 2018 YoY comparisons use the official CAPMAS 2016/17 governorate reference.
- HCWW calculated per-capita values are used in Core. Official CAPMAS all-provider per-capita values remain source-reference only.
- WASH is a 2021 cross-section (27 listed, 26 included); SDG6 is a separate 2023 benchmark (26/27 available).
- Irrigation efficiency is the verified CAPMAS 2020 national snapshot (11 crop rows + 8 system rows).
- Treated sewage and agricultural drainage reuse are separate water streams. Do not add them together.
- Active agricultural drainage reuse is 2018–2023 only; no 2024 value is present in the selected source.
- National and regional facts must not be treated as governorate-year observations.
- The 2024 HCWW provider-level consumed total is 6,987.6 MCM; the sum of governorate Core reported water is 7,004.5 MCM. The documented +16.9 MCM reporting/aggregation discrepancy is intentional. Use the official provider-level total for the national provider KPI.
