# Release Integrity Validation — 7 Dec 2026

**Command:** `python 07_Testing_and_QA/validate_release.py`

**Exit code:** `0`

```text
PASS | Core: exactly 189 records
PASS | Source/audit Core: exactly 189 records
PASS | Seven reference years 2018–2024
PASS | 27 unique governorates
PASS | Unique governorate-year pairs
PASS | No null/zero production and population
PASS | 2018 YoY blank for all 27 governors
PASS | 162 valid 2019–2024 YoY fields
PASS | HCWW 2018/2024 production totals
PASS | Population 2018/2024 totals
PASS | Production and population growth rates
PASS | Produced per resident values
PASS | 2018-based net national benchmark gap
PASS | WASH 2021: 26 governors included
PASS | SDG6 2023: 26 scores available
PASS | FY2023/24 treated and collected ratio
PASS | 2023 drainage reuse
PASS | Final PBIX ZIP package CRC checks
PASS | Latest PBIX includes 9 expected internal pages (7 analytical + Home + Tooltip)
PASS | Final PPTX is packaged
PASS | DEPI infographic is packaged

RESULT: 21 passed, 0 failed
```

This verifies the supplied core CSV, selected contextual CSV values, PBIX archive integrity, its page definitions and delivery file presence. It does **not** execute Power BI visuals, refresh paths, MySQL Workbench, GitHub upload or data-source re-download. See `Manual_Test_Plan.md` for these outstanding checks.
