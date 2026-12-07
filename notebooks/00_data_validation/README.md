# Phase 0 — Data Understanding & Validation

Run `00_Phase0_Data_Understanding_Validation.ipynb` first.

This notebook is read-only. It checks:
- Source table structure, governorate/year coverage and duplicate keys.
- Missing counts and percentages.
- Water calculation consistency and selected unusual values for review.
- WASH survey coverage for 2021 only (26 included governorates out of 27 listed).
- The separate 2023 SDG6 benchmark and supplementary CAPMAS source extracts.
- Agreement between the original master and the frozen validated master.

No source values are overwritten, imputed or deleted. Phase 0 is source understanding and validation; feature calculations are performed in the six Phase 1 notebooks.

After Phase 0, run the six Feature Engineering notebooks and then the six EDA notebooks in numeric order.
