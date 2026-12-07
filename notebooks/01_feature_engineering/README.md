# Phase 1 — Python Feature Engineering

Run these six notebooks in order. Each notebook uses simple Pandas steps: **load → check → calculate → validate → save**.

| Task | Notebook | Main output |
|---|---|---|
| P1-01 | `01_Water_Feature_Engineering.ipynb` | `data/interim/water_governorate_features_2018_2024.csv` |
| P1-02 | `02_Population_Feature_Engineering.ipynb` | `data/interim/population_governorate_features_2018_2024.csv` |
| P1-03 | `03_HCWW_Per_Capita_Feature_Engineering.ipynb` | `data/interim/hcww_per_capita_features_2018_2024.csv` |
| P1-04 | `04_WASH_Survey_Preparation_2021.ipynb` | 2021 EFHS WASH cross-section (27 listed; 26 included) |
| P1-05 | `05_SDG6_and_National_Context.ipynb` | SDG6, provider, irrigation, wastewater and drainage-reuse features |
| P1-06 | `06_Integration_and_Final_QA.ipynb` | Final Core, Supplementary and Dimension CSVs in `data/analysis_ready/` |

## Important rules

- Raw and validated source files are read-only.
- The three HCWW calculated per-capita measures are kept in Core and have 189/189 values.
- Official CAPMAS all-provider per-capita values are not included in Core.
- FY2021/22 reported-water YoY remains missing because Sold Water and Consumed Water are not like-for-like.
- WASH is a 2021 cross-sectional supplementary dataset only; North Sinai is unavailable. No 2014 comparison or annual values are created.
- National wastewater and agricultural drainage reuse remain separate tables. Active national drainage-reuse observations are restricted to 2018–2023; the original source history is preserved in RAW.

All active Python data-preparation code is in these notebooks. Intermediate outputs are in `data/interim/`; final SQL/Power BI inputs are in `data/analysis_ready/`.
