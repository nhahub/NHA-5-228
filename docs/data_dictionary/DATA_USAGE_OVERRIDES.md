# Canonical Data Usage Rules — 16 November 2026

This file takes precedence over older source descriptions when building EDA, SQL and Power BI outputs. Raw source files remain unchanged.

| Field / dataset | Approved meaning | Unit / grain | Usage rule |
|---|---|---|---|
| `total_water_reported_mcm` | Sold Water in 2018–2021; Consumed Water in 2022–2024 | MCM; governorate-year | Do not compare 2021→2022 as a like-for-like change. |
| `reported_water_gap_mcm` | Produced Water minus Reported Water | MCM; governorate-year | Accounting/reporting gap, not confirmed physical leakage. |
| `reported_water_gap_rate_pct` | 100 × accounting gap / produced water | %; governorate-year | Label as reported-water gap rate, not leakage rate. |
| `hcww_produced_per_capita_m3_year` | HCWW produced water divided by matched population | m³/person/year; governorate-year | Complete 189/189; use in Core. |
| `hcww_reported_per_capita_m3_year` | HCWW sold/consumed water divided by matched population | m³/person/year; governorate-year | Complete 189/189; label sold vs consumed basis and avoid the definition break. |
| `hcww_gap_per_capita_m3_year` | HCWW accounting gap divided by matched population | m³/person/year; governorate-year | Complete 189/189; accounting gap, not physical leakage. |
| `same_regime_yoy_allowed` | Whether a reported-water comparison is consecutive and uses the same basis | Boolean; governorate-year | Canonical comparison flag. |
| `comparison_status` | Reason a YoY comparison is available or blocked | Text; governorate-year | Use instead of the old `reported_gap_yoy_comparable_to_prior_year` flag. |
| Official CAPMAS per-capita fields | Published all-provider reference values | m³/person/year; published source geography | Raw/source reference only; excluded from Core and standard Power BI model. |
| WASH 2021 | Household survey indicators from EFHS 2021 | %; governorate-survey year | Cross-sectional comparison across 26 included governorates. North Sinai is unavailable; no 2014 comparison or annual time series. |
| SDG6 localization 2023 | Official localized Goal 6 benchmark score | 0–100; governorate, 2023 | Separate from household WASH indicators. 26/27 scores available. |
| FQ4 CAPMAS 2020 irrigation | Crop-level water-delivery efficiency and average system efficiency | %; national snapshot | Keep the two measure types separate; not governorate performance. |
| Treated sewage 2018/19–2023/24 | Treated and collective sanitary sewage | MCM; national fiscal year | Use the verified CAPMAS Table 5/Table 7 extract. Do not allocate to governorates. |
| Agricultural drainage reuse | Reused agricultural drainage water | MCM; national year or regional FY2019/20 | Separate from municipal treated sewage; do not add or divide one by the other. |

## WASH denominator and interpretation

- Improved drinking-water source is not the same as safely managed drinking water.
- Improved non-shared toilet facility is not the same as safely managed sanitation.
- Handwashing with soap and water is calculated among households whose handwashing location was observed; use `handwashing_location_observed_n` as its denominator.
- The 2021 EFHS values are a single survey wave. Use them for descriptive governorate comparisons only; do not claim a trend or statistical significance without survey-design-aware uncertainty estimates.

## Held source extracts

- `data/raw/02_SDG6/wastewater_national_panel.csv`: physical unit is not visible in the project extract; do not use in the approved analysis.
- `data/raw/03_Agriculture/irrigation_system_efficiency.csv`: 2019–2023 visualization extract; method definition is not sufficiently documented. Use the CAPMAS 2020 bulletin snapshot for FQ4.

| `fact_agricultural_drainage_reuse_national_2018_2023` | National agricultural drainage water reused | MCM; Egypt × calendar year | Active analysis includes 2018–2023 only. Keep separate from municipal treated sewage; do not allocate to governorates or calculate one stream as a share of the other. Raw source history before 2018 remains unchanged in RAW; no 2024 value is present in the selected source extract. |
