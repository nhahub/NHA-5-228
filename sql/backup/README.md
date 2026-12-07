# Current SQL backup

**File:** `egypt_water_sustainability_curated_v3_FINAL_backup_2026-11-16_171326.sql`  
**Database:** `egypt_water_sustainability_curated_v3`  
**Dump completed:** 16 November 2026, 17:13:26  
**MySQL:** 8.0.46

## Static audit result

- 13 base tables.
- 13 INSERT blocks containing 483 records in total.
- 11 unique final views; names match the 11 `CREATE VIEW` declarations in `../Analysis_Queries_and_Views.sql`.
- 13/13 table schemas match the approved `data/analysis_ready/` CSV headers and column order.
- 13/13 table data sets match their approved CSVs row-for-row (483/483 records), after normalizing SQL `NULL`, CSV blank cells and numeric formatting.
- No duplicate primary keys in the 12 tables that declare a primary key.
- The irrigation snapshot has no declared primary key; its five-column natural key is unique across all 19 rows.
- Core, YoY, WASH and SDG6 governorate/year references have no unmatched dimension values.

Full audit details: `../../docs/qa/SQL_BACKUP_OFFLINE_AUDIT.json`.

## Restore warning

This is a backup dump, not a Power BI import file. A runtime restore test has **not** been performed in this handoff.

The dump contains `DROP TABLE` / `DROP VIEW` statements and view definitions with `DEFINER='root'@'localhost'`. Never restore it over the active database. For a restore test, create and select a separate empty test schema, use an account with the required privileges, and check the view definers/permissions. Keep the live v3 database untouched.
