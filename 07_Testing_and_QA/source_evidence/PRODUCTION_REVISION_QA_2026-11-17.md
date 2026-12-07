# Production-First QA and Scope Report — 17 November 2026

## Dataset checks
- Original Core: **189 rows × 40 columns**; **27 governorates × 7 years**; unique governorate/year key.
- New Python reporting dataset: **189 rows**, production/population positive and complete.
- Production YoY: **27 blanks for 2018**, **162 values for 2019–2024**; legitimate comparison 2021→2022 retained.
- Original Core/source CSV and frozen SQL schema/import remain byte-identical to user upload (see accompanying source hash check).
- Active visual output: **29 PNGs**, no old Sold/Consumed/accounting-gap named charts.

## Reproducible numerical outcomes
- HCWW production volume: **8,751.54 MCM (2018)** → **9,404.60 MCM (2024)** = **+7.46%**.
- Population totals: **96,279,000** → **105,914,499** = **+10.01%**.
- Produced per resident: **90.90** → **88.79 m³/year** = **-2.31%**.
- FQ7 exploratory review list: **5** (Sharkia, Beni Suef, Gharbia, Aswan, Minya).
- FQ8 2022–2024: **20 increased / 7 decreased**.
- SQL semantic test via SQLite: **13 tables**, all new views and queries succeeded; Python-to-SQL parity for annual production, per-resident ratio, endpoint growth and priority screen passed.

## Execution status
- Phase 0 plus Phase 1 (7 notebooks) and Phase 2 (six notebooks) passed; the long sequential run ended after 12 passes due to environment timeout, and the 13th notebook was run separately and passed. See the notebook execution logs.
- **MySQL Workbench live execution of revised SQL: NOT DONE HERE.** Run the updated SQL file on your installed MySQL database and compare a small selection of results.
- **Power BI Desktop PBIX: NOT EDITED OR VERIFIED.** The uploaded placeholder/report file remains unchanged. It should not be described as a completed dashboard.

## Interpretation constraints
- Water produced is not water consumed, individually delivered or necessarily safe at point of use.
- Population snapshots refer to January 1 whereas production is annual fiscal-year reported; per-resident is a descriptive annual ratio.
- Current company-cluster labels are not assumed to represent unchanged historical provider boundaries.
- Large governorate changes such as Matrouh require source review, even when the numbers are traceable.
- FQ5/FQ6/FQ9 are distinct sources/grains; do not manufacture joins or annual observations.
