# Power BI Production-First Model Guide — 17 November 2026

## Option A: simplest CSV import (recommended for a beginner)
Import these three files from `data/analysis_ready/`:

- `core/fact_production_population_reporting_2018_2024.csv` — 189 rows
- `dimensions/dim_governorate.csv` — 27 governorates
- `dimensions/dim_year.csv` — 7 years

Create single-direction **1-to-many** relationships from the dimension tables to the reporting fact. The reporting CSV was created by Python; do not manually change it in Excel or Power Query.

## Option B: MySQL database
Use the existing imported 13-table database `egypt_water_sustainability_curated_v3` and execute revised `sql/Analysis_Queries_and_Views.sql`. Import the base `fact_governorate_water_population` and dimension tables (or choose a clearly documented combination of views, **not** both duplicated as unrelated fact tables). Hide raw historical reported-water columns from the report view; they remain present for QA.

**Set the Executive KPI page to one selected year (default: 2024).** Do not show the seven-year sum of production as if it were production in one year.

## Main measures (use one model option)
If using CSV Option A, rename the reporting fact in Power BI to `ProductionFact`:

```DAX
Produced Water (MCM) = SUM(ProductionFact[total_water_produced_mcm])
Population = SUM(ProductionFact[population_estimate])
Produced per Resident (m3) =
DIVIDE([Produced Water (MCM)] * 1000000, [Population])
```

Production YoY: when a single year is selected, compare the production volume with the preceding year's volume using the `dim_year` year dimension; alternatively use precomputed `production_yoy_pct` for governorate-year line charts. **Do not sum, average unweighted, or total production YoY across all governorates.** The 2018 YoY is intentionally blank.

## Page guide
1. Executive Overview — year, produced water, population, produced water per resident.
2. Governorate Production Trend — annual chart, governorate ranking, production index (FQ1/2/8).
3. Population Pressure — governorate growth comparison and transparent review shortlist (FQ3/4/7).
4. Household WASH / SDG6 — explicitly separate 2021 / 2023 snapshots (FQ5).
5. Wastewater / Reuse / Providers — distinct national time-series and FY2023/24 provider production (FQ6/9).

## Important safeguards
- No active visual for Sold/Consumed volumes, mixed reported gap, or the old 162-row comparable reported-YoY fact.
- Produced water per resident is **not** individual drinking-water consumption or proof of service adequacy.
- Governorate production is HCWW only; the FY2023/24 provider national chart includes other providers. The All Providers total must not be summed a second time.
- WASH and SDG6 snapshots are not annual trends. National/regional facts are separate from governorate-level data.
- Existing `grad_prpject.pbix` was **not edited**. It is a pre-existing incomplete placeholder; new report visuals and live relationship tests must be built in Power BI Desktop.
