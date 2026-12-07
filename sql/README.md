# MySQL SQL handoff — production-first revision

The original 13-table schema, import package and backup have not been modified. The revised `Analysis_Queries_and_Views.sql` drops obsolete analytical gap views and creates production/population views plus FQ1–FQ9 SELECT queries. These use the same base tables; do not create duplicate imported tables.

**Run once after your database is populated:** `Analysis_Queries_and_Views.sql` (MySQL 8+). `USE egypt_water_sustainability_curated_v3;` assumes the database name from the original project. The script is safe to rerun for its views (drops/recreates them), but refreshing existing dependent Power BI visuals may require updating field names.

**Verification completed here:** SQLite semantic emulation using all 13 CSV tables and numerical Python/SQL parity for main results. **Not tested:** actually applying the revised SQL in live MySQL Workbench or restoring the historical SQL backup.

`SQL_LIVE_VALIDATION_REPORT_2026-11-16.md` and SQL backups are **historical** checks of the old database, not proof of the current revised views. Keep these for provenance; do not reuse historical old views in the new dashboard.
