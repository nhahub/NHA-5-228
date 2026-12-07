# FY2022 governorate-level water YoY — official-source check

## Source findings

- **FY2020/2021:** CAPMAS, *Annual Bulletin of Pure Water & Sanitation Statistics 2020/2021*, **Table 8** (HCWW governorates) reports **Produced** and **Sold** water. 2021 consumed water is also published at the **all-provider national** level (8,500.4 MCM), not as a verified 27-governorate HCWW consumed series in Table 8. Official bulletin: https://censusinfo.capmas.gov.eg/Metadata-ar-v4.2/index.php/catalog/1814/download/6410
- **FY2021/2022:** CAPMAS, *Annual Bulletin 2021/2022*, **Table 9** (HCWW governorates) reports **Produced** and **Consumed** water. Bulletin: https://censusinfo.capmas.gov.eg/metadata-en-v4.2/index.php/catalog/641/download/1788
- **National comparison:** CAPMAS 2021/2022 Table 3 gives all-provider consumed 8,500.4 MCM in FY2021 and 8,763.3 MCM in FY2022 (+3.0928%). This cannot be allocated to governorates or treated as HCWW-only change.

## What this means

The 27 missing `reported_water_yoy_pct` cells for FY2022 are **not missing by accident**. A valid HCWW consumed 2021 denominator for every governorate was not verified. Using **Sold 2021 / Consumed 2022** is not valid, and substituting national values, interpolation, averages, or the 2021 all-provider official per-capita measure would create unsupported data.

## Useful alternative without inventing numbers

`data/processed/fy2022_production_yoy_review.csv` contains **27/27** year-to-year changes in **produced** water, FY2021→FY2022, from the existing HCWW governorate panel. The calculations are shown in the `01_Water_Feature_Engineering.ipynb` notebook.

- This is **not** reported-water growth, and it **does not fill** `reported_water_yoy_pct`.
- The production comparison is labelled **REVIEW_ONLY** because changes in coverage/stations should be checked before interpreting its trends as performance.
- For reported-water change across 2021→2022, use the separately published **all-provider national** +3.09% indicator *only* at national scale, with the different geographic/provider scope explicitly identified.

## Release decision

**Reported-water growth remains 162/189; 27/27 FY2022 governorate-level values remain NULL by design.** The separate production comparison is 27/27 available; core metrics and original datasets are unchanged.

## Final EDA handoff check (2026-10-31)

The Water EDA notebook now displays the annual coverage of both YoY indicators and stops if any of these conditions fail: 189/189 produced-water YoY values, 162/189 comparable reported-water YoY values, and exactly 27 `NULL` reported-water YoY values in 2022. The annual gap-rate chart already separates the Sold (2018–2021) and Consumed (2022–2024) regimes. This is a legitimate *not-applicable* case, not an imputation problem. No additional input datasets or new analytical charts are needed.
