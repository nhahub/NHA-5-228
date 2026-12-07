# Egypt Water Analytics | DEPI — Professional Data Analyst

**From official water data to defensible production, population and sustainability insights.**

**Team:** Mohamed Ahmed · Ahmed Elshamy · Yasmin Ahmed · Rawan Assem

## What the project answers
Is HCWW drinking-water **production** growing at the same pace as the population across Egypt's governorates? The primary analytical table has **27 governorates × 7 years (2018–2024) = 189 unique observations**. Separate official datasets add WASH 2021, SDG6 localization 2023, sewage treatment, agricultural drainage reuse and national-provider production.

**Evidence boundary:** water **produced** is not water **delivered to households**, individual use, service reliability or confirmed shortage. A modelled 2018-based benchmark gap is *not* an actual water deficit. WASH and SDG6 are separate snapshots, not seven-year series.

## Project workflow
`CAPMAS + EFHS + MPED/UNDP datasets → Python cleaning and derived indicators → MySQL/SQL verification → Power BI report → benchmark analysis and review priorities`

## Main verified results (2018 → 2024)
| Measure | Outcome |
|---|---:|
| HCWW production | 8,751.54 → 9,404.60 MCM (**+7.46%**) |
| Population | 96.279 → 105.914 million (**+10.01%**) |
| Produced water per resident | 90.90 → 88.79 m³/year (**−2.31%**) |
| Production-growth minus population-growth | **−2.55 percentage points** |
| Benchmark reference gap | **222.8 MCM** versus 2018 per-resident level (not a proven shortage) |
| Screening shortlist | **5 governorates** (Sharkia, Beni Suef, Gharbia, Aswan, Minya) |

## Repository layout
| Location | Contents |
|---|---|
| `01_Project_Management/` | Project plan, deliverables, responsibilities, risks and success metrics |
| `02_Literature_Review/` | Documented evidence/source review and official source references |
| `03_Requirements/` | Functional requirements, stakeholder needs and acceptance criteria |
| `04_System_Analysis_and_Design/` | Architecture, data flow, real-table ERD, design decisions |
| `05_Implementation/` | Original active Python notebooks, raw and curated data, SQL and output charts |
| `06_Power_BI/` | Latest provided PBIX (Home + 7 analysis pages + hidden tooltip) |
| `07_Testing_and_QA/` | Repeatable data-integrity script, result and prior QA evidence |
| `08_Documentation/` | User guide, technical documentation, interpretation guardrails |
| `09_Presentation/` | Final 25-slide PowerPoint presentation |
| `10_Infographic/` | Editable DEPI roadmap and 2560×1440 image |

## Run / validate
1. Install Python, preferably in a virtual environment; `pip install -r requirements.txt`.
2. Work from `05_Implementation/` when opening notebooks; use this exact order: Phase 0, the six numbered Phase 1 notebooks, and the six numbered Phase 2 notebooks.
3. **Release dataset test**: from the repo root, run `python 07_Testing_and_QA/validate_release.py` (Python standard library only). It checks current CSVs, scopes and embedded PBIX package structure; it does not claim to run the Power BI engine or MySQL.
4. SQL setup: follow `05_Implementation/sql/README.md` and its `import_package_v3/README.md`. Load tables into a **new/empty** MySQL database only. If already populated, do *not* re-import; run analytical queries and validation only.
5. Power BI: open `06_Power_BI/Egypt_Water_Analytics_Final.pbix` in Power BI Desktop. You may need to update the CSV source paths under **Transform data → Data source settings**, apply, and test page interactions before publishing.
6. See `08_Documentation/User_Manual.md` for how to present and explore the report.

## Official source families
- CAPMAS drinking water/sanitation bulletins and population estimates (see `07_Testing_and_QA/source_evidence/SOURCE_VERIFICATION_REGISTER.csv`).
- CAPMAS Egyptian Family Health Survey 2021, governorate WASH profile.
- MPED/UNDP 2023 SDG 6 localization benchmark.
- CAPMAS sewage-treatment and agricultural drainage-reuse tables (separate years/scopes).

## Disclosure, reproducibility and final sign-off
The release tester is reproducible, but the **current release has not been live-executed in Power BI Desktop or MySQL by this packaging process**. Some Power BI data-source paths are machine-specific. Verify the final PBIX visuals, refresh, buttons, all years, and MySQL execution on the presenter's machine before presentation. Historical source-verification flags remain documented; source materials were not fully re-downloaded by this packaging run.

The existing `Plan.docx`, `Requirements.docx` and `Literature_Review.docx` seen in the shared GitHub screenshot were **not included in the uploaded ZIP and were not retrievable through the public link**. The matching files here are *new replacements grounded in the supplied project*, not copies or a verification of those older GitHub documents. Confirm the team assignment details in the project plan.

**GitHub target (provided by team):** https://github.com/nhahub/NHA-5-228

## GitHub upload
See [GITHUB_UPLOAD_GUIDE_AR.md](GITHUB_UPLOAD_GUIDE_AR.md). **Extract the archive first and upload its contents**; uploading the ZIP file alone will not make the project browsable.
