# Technical Documentation
## Toolchain
**Python** with Pandas and NumPy (data cleaning/derivations), Matplotlib/Seaborn (analysis visuals), Jupyter Notebook; **MySQL / SQL** (13-table curated model and verification queries); **Microsoft Power BI** (interactive measures, report and navigation). No independently verified AI, API service or machine-learning modules.

## Reproducibility and dependencies
See root `requirements.txt`. Run notebooks from `05_Implementation` in the order in `README.md`. SQL loading procedures in `05_Implementation/sql/import_package_v3/README.md`. `06_Power_BI` contains a binary PBIX; since it depends on local source paths, refresh may need reconfiguration.

## Primary dataset contract
File: `05_Implementation/data/analysis_ready/core/fact_production_population_reporting_2018_2024.csv`.
Seven fields: governorate, reference_year, fiscal_year, total_water_produced_mcm, population_estimate, produced_per_resident_m3, production_yoy_pct. Unique governorate+reference_year and positive population/production. `production_yoy_pct` for 2018 intentionally blank. The 40-column audit/source core is retained separately.

## Analytical units and distinct data grains
- HCWW governorate-year fiscal production (`MCM`) / population (`people`) at January reference.
- WASH household indicators (survey snapshot 2021, 26 valid governors).
- SDG6 localization score (2023, 26 available governors).
- National treated/collected sanitary sewage (fiscal-year volume).
- National reused agricultural drainage (calendar-year volume; regional breakdown FY2019/20).
- Provider shares (FY2023/24 national providers; includes an all-provider total row that must not be re-summed).

## SQL model
`05_Implementation/sql/Create_Database_Tables.sql`, `sql/import_package_v3/`, `sql/Analysis_Queries_and_Views.sql`, `sql/Data_Quality_Checks.sql`. Do not load imports into an already-populated database. Historical reported/sold/consumed fields remain for provenance but must not be used as causal leakage measurement.

## Quality & limitations
Automated CSV integrity test covers core completeness and headline arithmetic. Previous Python / SQLite SQL parity evidence is preserved, but cannot replace a new **MySQL Workbench** run. PBIX package file and pages can be inspected statically; actual visual operation/refresh/publishing must be tested by a Power BI Desktop user.

## Data access and privacy
Supplied datasets are official aggregated governorate/national data. Never commit personal Microsoft authentication tokens, Power BI credentials or browser cookies. Sharing a live Power BI report depends on account permissions and licenses.

## Data provenance
Refer to `07_Testing_and_QA/source_evidence/SOURCE_VERIFICATION_REGISTER.csv`, `FINAL_SOURCE_REVIEW.md`, `FINAL_DATA_SCOPE_AND_GAPS.md` and the source-URL fields in the tables.
