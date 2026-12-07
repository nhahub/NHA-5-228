# Approved Active Analysis Period Policy

**Approved scope:** 2018–2024 for the main project. Every active supplementary time series must use only observations from 2018 onward, and must stop at the latest year actually present in its verified source. A source ending before 2024 is not extended or interpolated.

## Agricultural drainage reuse (FQ6)

- The original CAPMAS source file `data/raw/03_Agriculture/agricultural_drainage_reuse_national.csv` contains 13 annual observations for 2011–2023. It is preserved unchanged in RAW for provenance.
- The active feature-engineered and Analysis Ready series includes **2018–2023 only** (six annual observations, MCM).
- The selected source extract contains no 2024 observation, so no 2024 value is inferred or filled.
- The regional FY2019/20 reuse table remains in scope because its period is within 2018–2024.
- Pre-2018 derived outputs are archived and are not loaded into active SQL or Power BI.

## Other supplementary coverage

- Treated sanitary sewage: 2018/19–2023/24 national fiscal-year series.
- Household WASH: 2021 cross-sectional survey only; no annual trend is claimed.
- SDG6 localization: separate 2023 benchmark.
- CAPMAS water-delivery efficiency: 2020 national snapshot.
- National provider context: 2023/24.

## Rule for future updates

Raw source files may contain historical observations outside the active period. Their presence does not make them part of the analysis. Only the filtered, documented outputs in `data/analysis_ready/` are approved for SQL and Power BI. Do not delete or edit the original raw history.
