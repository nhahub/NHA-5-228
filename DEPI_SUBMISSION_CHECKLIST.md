# DEPI Project Submission Checklist — 7 Dec 2026
The official uploaded **Project Documentation Guidelines** request planning, literature review, requirements, system analysis/design, implementation, version control, execution instructions, testing/QA, final presentation and a single-slide infographic. Video demo is explicitly optional. All documents should go on GitHub.

| Requirement | This package | Status / follow-up |
|---|---|---|
| Proposal, plan, milestones, risk/KPIs | `01_Project_Management/` | Drafted from verified scope; **team role owners not independently confirmed** |
| Literature review | `02_Literature_Review/` | Official data and source-method review; existing GitHub Literature_Review.docx not retrieved |
| Requirements | `03_Requirements/` | Functional, non-functional, use cases, acceptance criteria; older GitHub copy not retrieved |
| System analysis/design | `04_System_Analysis_and_Design/` | Real component/data flow, ERD SVG/PNG/source, UI/UX guidance |
| Source code | `05_Implementation/notebooks/`, `sql/` | Original active source and accompanying data retained |
| GitHub & history | This ZIP ready to upload | **Cannot create real commits or verify branching history**; upload/push yourself |
| Database | SQL scripts, import package | **Live MySQL re-run pending** |
| Dashboard | `06_Power_BI` | Latest user-provided PBIX included; live Desktop test pending |
| Data QA | `07_Testing_and_QA` | Data-integrity script + generated report; live app test separate |
| User guide and technical docs | `08_Documentation` | Present |
| Final presentation | `09_Presentation` | Latest provided updated 25-slide PPTX |
| Single image infographic | `10_Infographic` | 2560×1440 PNG plus editable slide |
| Video demonstration | Not included | Optional under guidelines |

## Final owner actions before declaring 100% complete
- [ ] Confirm/edit ownership of team workstreams in `01_Project_Management/Team_Roles_and_Action_Register.md`.
- [ ] Reconcile any important text in previous GitHub `Plan.docx`, `Requirements.docx` and `Literature_Review.docx` (not supplied in ZIP; no access here).
- [ ] Open PBIX in Power BI Desktop, repair paths and test visuals and publishing permission.
- [ ] Verify SQL revision in live MySQL and save test evidence/screenshot.
- [ ] Upload repository contents, verify GitHub list and README, check no secrets/oversized files.

**Removed intentionally:** historical `data/archive`, `docs/archive`, `outputs/archive`, notebook checkpoints, two legacy/incomplete PBIX files, obsolete accounting-gap project plan, and duplicate preview artifacts. The original ZIP remains untouched; preserve it locally if provenance archives are needed.
