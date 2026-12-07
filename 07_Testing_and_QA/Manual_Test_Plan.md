# Manual Test Plan — Required before claiming live-system validation
| Test | Method | Current sign-off |
|---|---|---|
| Power BI open | Open latest PBIX in Desktop without fatal errors | **Needs user verification** |
| Pages | Confirm Home + 7 analysis pages and tooltip | Static package inspection completed; interactive test pending |
| Year filter | Switch 2022 / 2023 / 2024 and check production KPIs | **Needs user verification** |
| Trend labels | Confirm 2018–2024 charts not mislabeled as single-year | **Needs user verification** |
| Nav buttons | Click each sidebar/Home button | **Needs user verification** |
| WASH/Sustainability | Check different sources, years and unweighted context | **Needs user verification** |
| Power BI refresh | Rebind CSV file paths, refresh and recheck totals | **Needs user verification** |
| MySQL script | Execute v3 import/query/QA with MySQL 8+ and record screenshots | **Needs user verification** |
| Python notebooks | Execute Phase 0, six Phase 1, six Phase 2 sequentially | Earlier execution reported in QA; **not rerun during packaging** |
| GitHub | Open repo after uploading, check README and download PBIX/PPTX | **Needs user verification** |

A pass of `validate_release.py` establishes integrity of supplied CSVs and file structure only; do not call it end-to-end Power BI or live MySQL integration testing.
