# Phase 2 — EDA (six notebooks, production-first)

Run after Phase 0 and six Phase 1 feature notebooks, in filename order. All production/population calculations read the existing `fact_governorate_water_population_2018_2024.csv` source without modifying it.

| Notebook | Questions |
|---|---|
| `01_Water_Production_and_Trends.ipynb` | FQ1, FQ2, FQ7, FQ8 — annual production and exploratory priority screen |
| `02_Population_and_Per_Capita.ipynb` | FQ4 and population background |
| `03_Population_and_Water_Relationships.ipynb` | FQ3 — production/population growth comparison |
| `04_WASH_and_SDG6.ipynb` | FQ5 — separate 2021/2023 snapshots |
| `05_National_Providers_and_Context.ipynb` | FQ9 — national production only |
| `06_Irrigation_and_Reuse_Context.ipynb` | FQ6 — sewage/reuse; national irrigation appendix |

**No Sold/Consumed figures belong to the active outputs.** The original data fields and source/QA archives are kept for traceability; do not import them as dashboard measures. A 2024 national produced-water-per-resident KPI must be `SUM(produced MCM) × 1e6 / SUM(population)`, not a sum or simple mean of governorate ratios.
