# Final Data Scope and Gaps — 16 November 2026

## Core analysis

- 189 observations: 27 governorates × 7 reference years (2018–2024).
- Core columns: 40, selected for water, population, HCWW calculated per-capita, same-regime YoY, QA flags and company-cluster analysis.
- Three HCWW calculated per-capita measures are complete: 189/189 each.
- Reported-water YoY has 162 valid comparisons and 27 missing comparisons in 2021/22 only. The missing values are intentional because the reporting basis changes from Sold Water to Consumed Water.
- 2018 reported-water YoY is now valid for all 27 governorates using the official CAPMAS 2016/17 governorate reference.

## Kept outside Core

- Official CAPMAS all-provider per-capita figures: source-reference only; they have a different scope and are not needed for the Core analysis because the HCWW calculated measures are complete.
- WASH 2021: household survey cross-section with 26 included governorates out of 27 listed; North Sinai remains unavailable. It is within the project period but does not support an annual trend.
- SDG6 localization 2023: separate benchmark, 26/27 scores available.
- Irrigation efficiency: approved FQ4 uses the CAPMAS 2020 bulletin snapshot; the 2019–2023 visualization extract stays raw-only pending method verification.
- Treated sewage: national fiscal-year series 2018/19–2023/24 in MCM.
- Agricultural drainage reuse: active national annual series 2018–2023 (six observations) and regional FY2019/20 table in MCM. The raw source includes earlier history, which remains preserved but is excluded from active analysis. No 2024 value is present in the selected source extract. Keep separate from municipal sewage.
- All-provider consumed-water bridge 2020/21–2021/22: national only; it does not fill the HCWW governorate-level 27 missing comparisons.

## Raw-only / held items

- `wastewater_national_panel.csv`: source unit not visible in the downloaded extract; not used in analysis-ready tables.
- `irrigation_system_efficiency.csv` 2019–2023 visualization extract: source-method definition is not fully documented; not used as the approved FQ4 result.
- CAPMAS official per-capita source reference: not imported into Core or the standard Power BI model.

## Missing-value decisions

| Dataset / field | Missing | Decision |
|---|---:|---|
| HCWW produced per capita | 0/189 | Keep calculated values |
| HCWW reported per capita | 0/189 | Keep calculated values; preserve sold/consumed basis |
| HCWW gap per capita | 0/189 | Keep calculated accounting gap values |
| Reported-water YoY and related gap YoY fields | 27/189 each | Leave NULL for FY2021/22 definition break |
| SDG6 score 2023 | 1/27 | Leave North Sinai unavailable |
| WASH 2021 | 1/27 | Leave North Sinai unavailable |

No median, zero, interpolation or unsupported back-calculation is used.
