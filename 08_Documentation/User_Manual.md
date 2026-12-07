# User Manual — Power BI Report
## Open
1. Install Power BI Desktop and sign into an authorized Microsoft account if needed.
2. Open `06_Power_BI/Egypt_Water_Analytics_Final.pbix`.
3. If a missing CSV source/path error appears, open **Transform data → Data source settings → Change source**, point sources to the files in `05_Implementation/data/analysis_ready/`, and apply/refresh. Saving local copies does not automatically update published reports.

## Explore the pages
| Page | How to use it |
|---|---|
| Home | Project introduction and navigation |
| Executive Overview | Choose one year (prefer default 2024), inspect KPIs and 2018–2024 historical line trends |
| Governorate Insights | Choose a year to compare 27 HCWW production values and calculated per-resident ratios |
| Growth & Priorities | Compare production/population growth; see five screened governorates |
| WASH & SDG6 | View **separate** 2021 and 2023 context snapshots, with 26 covered governors |
| Sustainability Context | See different fiscal/calendar national sewage, reuse and provider indicators |
| Gap Decomposition | Understand 2018-produced-per-resident reference versus actual 2024 production |
| Evidence-Based Prioritization | Inspect largest **positive reference** volume gaps and follow-up review labels |

## Interpret with care
A governorate's production does not equal water delivered to each household; `m³/person/year` is **produced-water volume ÷ population**. The 222.8 MCM national gap is a modelled 2018-based comparison, not a confirmed shortage. The five screening governorates and the eight largest absolute gaps answer **different questions** and need not match.

## Publish or present
Open and test every page first. Use **Home → Publish** in Power BI Desktop, choose the intended workspace, and review any replace/overwrite prompt carefully; permissions determine who can edit/read. Use the included PowerPoint deck for offline presentation if the live Power BI connection is unavailable.

## Troubleshooting
- Blank graphs: inspect source paths, transformations, selected year/governorate, model relationships, and refresh errors.
- Wrong national total: check that the fiscal/year slicer filters to one year and that provider total rows aren't added twice.
- Buttons do nothing: test in Report view (some Power BI interactions require Ctrl+click while editing).
- MySQL error: consult SQL import/readme and avoid re-creating populated tables.
