# System Analysis, Architecture & Data Flow
## Architecture — actual analytical components
The project is an **offline/desktop-first analytics pipeline**; it does not claim a web frontend, deployed API, machine learning, LLM or cloud backend.

```mermaid
flowchart LR
 CAP[CAPMAS
Water & population] --> RAW[(Raw CSV / source tables)]
 EFHS[EFHS 2021
WASH] --> RAW
 SDG[MPED/UNDP
SDG6 2023] --> RAW
 RAW --> P[Python notebooks
Validate / prepare / derive]
 P --> CUR[(Curated CSVs
27 x 7 core)]
 CUR --> SQL[(MySQL
13 tables)]
 SQL --> CHECK[SQL views / QA]
 CUR --> BI[Power BI
Report & measures]
 CHECK -. independent parity check .-> BI
 BI --> OUT[Insights / benchmark gaps
review priorities]
```

## Data flow (DFD context)
1. **External entities / sources:** CAPMAS, Egyptian Family Health Survey 2021, UNDP/MPED SDG6.
2. **Processes:** acquire/normalize data → validate keys/values → derive population/production metrics → SQL import/queries → interactive reports.
3. **Data stores:** raw files, validated/interim files, 189-row curated core, supplementary scope-specific CSVs, MySQL 13-table database, Power BI model.
4. **Outputs:** 2018–2024 production trends, 2024/2018 ratio comparisons, governorate shortlist, WASH snapshots, wastewater/reuse and national provider insights.

## Database modelling
Actual MySQL schema is `05_Implementation/sql/Create_Database_Tables.sql`; a high-level diagram is in `Database_ERD.svg` (source `Database_ERD.dot`).
- `dim_governorate` (**governorate** primary key) and `dim_year` (**reference_year** primary key).
- `fact_governorate_water_population` uses composite key (**governorate**, **reference_year**), foreign keys to both dimensions.
- `fact_governorate_reported_yoy_comparable` is *historical audit*, not an active analysis fact.
- WASH (survey year + governorate), SDG6 (governorate) and several national-provider, sewage and drainage context tables have different grains. They are not joined to fabricate governorate-year values.

## Power BI implementation
Latest supplied PBIX has nine internal pages: Home, Executive Overview, Governorate Insights, Growth & Priorities, WASH & SDG6, Sustainability Context, Gap Decomposition, Evidence-Based Prioritization, and a hidden tooltip. The report needs runtime check in Desktop; JSON inspection only verifies page definitions and package integrity.

## Measure definitions (reproducible)
```text
Produced per resident (m³/year) = produced water (MCM) × 1,000,000 / estimated population
Production growth 2018→2024 (%) = (production_2024 / production_2018 − 1) × 100
Population growth 2018→2024 (%) = (population_2024 / population_2018 − 1) × 100
Growth gap (pp) = production growth (%) − population growth (%)
2024 benchmark volume (MCM) = 2018 production (MCM) × population_2024 / population_2018
Net benchmark gap (MCM) = 2024 benchmark volume − actual 2024 production
```
These are descriptive comparisons; no causal or shortage inference is implied.

## Application lifecycle
`Acquire → Clean → Validate → Analyze → Model → Visualize → Verify → Present`
**Deployment:** PBIX is used locally or published by a licensed workspace member to Power BI Service; hosting/refresh credentials and cloud capacities are not specified by project documents. No automated deployment pipeline is claimed.

## Supporting diagrams
- `Use_Cases.png/.svg` — analyst/evaluator functions mapped to the dashboard and validation tasks.
- `Activity_Workflow.png/.svg` — actual analytical pipeline steps.
- `Data_Flow.png/.svg` — high-level source-to-dashboard process.
- `Database_ERD.png/.svg` — relationships from available schema (not a fictitious web-app class diagram).

**Applicability:** standalone state/class/UI interaction sequence diagrams for an absent backend application were not invented.
