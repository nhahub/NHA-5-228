-- ============================================================================
-- Egypt Water Sustainability Analytics
-- 05 - DATA QUALITY & VALIDATION (WORKING CONSOLIDATION)
-- Based on reviewed MySQL Workbench SQL Files 10–21 and 25–30, 2026-11-23.
-- This is a READ-ONLY audit script; it does NOT CREATE/ALTER/DROP data objects.
-- Temporary PREPARE/DEALLOCATE is used to generate per-table row counts.
-- Current database: egypt_water_sustainability_curated_v3
-- Review edition. Run only against the intended database; no live rerun done here.
-- ============================================================================

USE egypt_water_sustainability_curated_v3;

-- 05.01 | Row counts for EVERY base table (SQL File 10)
SET SESSION group_concat_max_len = 1000000;

SELECT GROUP_CONCAT(
    CONCAT(
        'SELECT ',
        QUOTE(table_name),
        ' AS table_name, COUNT(*) AS row_count FROM `',
        REPLACE(table_name, '`', '``'),
        '`'
    )
    ORDER BY table_name
    SEPARATOR ' UNION ALL '
)
INTO @count_sql
FROM information_schema.tables
WHERE table_schema = DATABASE()
  AND table_type = 'BASE TABLE';

PREPARE count_stmt FROM @count_sql;
EXECUTE count_stmt;
DEALLOCATE PREPARE count_stmt;

-- 05.02 | Complete column-level schema audit (SQL File 11)
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    COLUMN_TYPE,
    IS_NULLABLE,
    COLUMN_KEY
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = DATABASE()
ORDER BY TABLE_NAME, ORDINAL_POSITION;

-- 05.03 | Actual foreign-key constraints (SQL File 12, TEST 1)
-- This also supersedes the narrower checks in SQL Files 17 and 18.
SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    COLUMN_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = DATABASE()
  AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME, CONSTRAINT_NAME;

-- 05.04 | Duplicate composite business keys in irrigation efficiency (SQL File 12, TEST 2)
-- PASS = zero result rows. An empty result set is normal here.
SELECT
    reference_year,
    measure_type,
    crop_group,
    crop_or_system,
    irrigation_system,
    COUNT(*) AS duplicate_count
FROM fact_capmas_water_delivery_efficiency_2020
GROUP BY
    reference_year,
    measure_type,
    crop_group,
    crop_or_system,
    irrigation_system
HAVING COUNT(*) > 1;

-- 05.05 | Governorate referential-integrity check across four facts (SQL File 12, TEST 3)
-- Includes the SQL Files 15/16 WASH-governorate check without duplication.
-- PASS = zero result rows.
SELECT 'fact_governorate_water_population' AS table_name,
       f.governorate
FROM fact_governorate_water_population f
LEFT JOIN dim_governorate d
  ON f.governorate = d.governorate
WHERE d.governorate IS NULL
UNION ALL
SELECT 'fact_governorate_reported_yoy_comparable',
       f.governorate
FROM fact_governorate_reported_yoy_comparable f
LEFT JOIN dim_governorate d
  ON f.governorate = d.governorate
WHERE d.governorate IS NULL
UNION ALL
SELECT 'fact_sdg6_localization_2023',
       f.governorate
FROM fact_sdg6_localization_2023 f
LEFT JOIN dim_governorate d
  ON f.governorate = d.governorate
WHERE d.governorate IS NULL
UNION ALL
SELECT 'fact_wash_household_survey',
       f.governorate
FROM fact_wash_household_survey f
LEFT JOIN dim_governorate d
  ON f.governorate = d.governorate
WHERE d.governorate IS NULL;

-- 05.06 | WASH structure, engine, and indexes (SQL File 13)
SELECT TABLE_NAME, ENGINE
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = DATABASE()
  AND TABLE_NAME IN (
    'dim_governorate',
    'dim_year',
    'fact_wash_household_survey'
  );

SHOW INDEX FROM fact_wash_household_survey;
SHOW CREATE TABLE fact_wash_household_survey;

-- 05.07 | WASH survey year against year dimension (SQL Files 13, 15, 16)
-- PASS = zero result rows.
SELECT DISTINCT w.survey_year
FROM fact_wash_household_survey w
LEFT JOIN dim_year y
  ON w.survey_year = y.reference_year
WHERE y.reference_year IS NULL;

-- 05.08 | WASH FK column compatibility: type, charset, collation (SQL File 14)
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    COLUMN_TYPE,
    IS_NULLABLE,
    COLUMN_KEY,
    CHARACTER_SET_NAME,
    COLLATION_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = DATABASE()
  AND (
      (TABLE_NAME = 'fact_wash_household_survey'
       AND COLUMN_NAME IN ('survey_year', 'governorate'))
      OR (TABLE_NAME = 'dim_year' AND COLUMN_NAME = 'reference_year')
      OR (TABLE_NAME = 'dim_governorate' AND COLUMN_NAME = 'governorate')
  )
ORDER BY TABLE_NAME, COLUMN_NAME;

-- 05.09 | Candidate linking columns across fact tables (SQL File 19)
-- Names are candidates ONLY; this is not evidence that an FK exists.
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    COLUMN_TYPE,
    IS_NULLABLE,
    COLUMN_KEY
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = DATABASE()
  AND TABLE_NAME NOT IN ('dim_governorate', 'dim_year')
  AND (
      COLUMN_NAME LIKE '%governorate%'
      OR COLUMN_NAME LIKE '%year%'
      OR COLUMN_NAME LIKE '%region%'
      OR COLUMN_NAME LIKE '%provider%'
  )
ORDER BY TABLE_NAME, ORDINAL_POSITION;

-- 05.10 | Year-dimension orphan counts across six facts (SQL File 20)
-- PASS = SIX result rows, with unmatched_rows = 0 in ALL six rows.
SELECT
    'fact_agricultural_drainage_reuse_national_2018_2023' AS table_name,
    'year' AS column_name,
    COUNT(*) AS unmatched_rows
FROM fact_agricultural_drainage_reuse_national_2018_2023 t
LEFT JOIN dim_year d ON t.year = d.reference_year
WHERE d.reference_year IS NULL
UNION ALL
SELECT
    'fact_all_provider_consumed_water_2020_2022',
    'reference_year',
    COUNT(*)
FROM fact_all_provider_consumed_water_2020_2022 t
LEFT JOIN dim_year d ON t.reference_year = d.reference_year
WHERE d.reference_year IS NULL
UNION ALL
SELECT
    'fact_capmas_water_delivery_efficiency_2020',
    'reference_year',
    COUNT(*)
FROM fact_capmas_water_delivery_efficiency_2020 t
LEFT JOIN dim_year d ON t.reference_year = d.reference_year
WHERE d.reference_year IS NULL
UNION ALL
SELECT
    'fact_national_provider_2024',
    'reference_year',
    COUNT(*)
FROM fact_national_provider_2024 t
LEFT JOIN dim_year d ON t.reference_year = d.reference_year
WHERE d.reference_year IS NULL
UNION ALL
SELECT
    'fact_national_treated_sewage_2018_2024',
    'reference_year',
    COUNT(*)
FROM fact_national_treated_sewage_2018_2024 t
LEFT JOIN dim_year d ON t.reference_year = d.reference_year
WHERE d.reference_year IS NULL
UNION ALL
SELECT
    'fact_sdg6_localization_2023',
    'report_year',
    COUNT(*)
FROM fact_sdg6_localization_2023 t
LEFT JOIN dim_year d ON t.report_year = d.reference_year
WHERE d.reference_year IS NULL;

-- 05.11 | SQL File 25 — View count and names
-- PASS: total_views = 11, followed by 11 distinct view names.
-- Object existence does NOT establish correctness or Power BI refresh.
SELECT COUNT(*) AS total_views
FROM INFORMATION_SCHEMA.VIEWS
WHERE TABLE_SCHEMA = DATABASE();

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.VIEWS
WHERE TABLE_SCHEMA = DATABASE()
ORDER BY TABLE_NAME;


-- 05.12 | SQL File 26 — Row counts of all 11 analytical views
-- Historical expected counts (verify after database refresh):
-- Core 2024: 27; annual production: 7; drainage national: 6;
-- drainage regions: 3; governorate growth: 27; production change: 27;
-- production YoY: 189; irrigation efficiency: 19; provider share: 3;
-- SDG6: 27; treated sewage trend: 6.
SELECT 'vw_core_2024_latest' AS view_name, COUNT(*) AS row_count
FROM vw_core_2024_latest
UNION ALL
SELECT 'vw_annual_production_population', COUNT(*)
FROM vw_annual_production_population
UNION ALL
SELECT 'vw_drainage_reuse_national', COUNT(*)
FROM vw_drainage_reuse_national
UNION ALL
SELECT 'vw_drainage_reuse_regions', COUNT(*)
FROM vw_drainage_reuse_regions
UNION ALL
SELECT 'vw_governorate_growth_2018_2024', COUNT(*)
FROM vw_governorate_growth_2018_2024
UNION ALL
SELECT 'vw_governorate_production_change_2022_2024', COUNT(*)
FROM vw_governorate_production_change_2022_2024
UNION ALL
SELECT 'vw_governorate_production_yoy', COUNT(*)
FROM vw_governorate_production_yoy
UNION ALL
SELECT 'vw_irrigation_efficiency_2020', COUNT(*)
FROM vw_irrigation_efficiency_2020
UNION ALL
SELECT 'vw_national_provider_share_2024', COUNT(*)
FROM vw_national_provider_share_2024
UNION ALL
SELECT 'vw_sdg6_localization_2023', COUNT(*)
FROM vw_sdg6_localization_2023
UNION ALL
SELECT 'vw_treated_sewage_trend', COUNT(*)
FROM vw_treated_sewage_trend;

-- 05.13 | SQL File 27 — Unique business keys in six analytical views
-- PASS = exactly SIX result rows, all duplicate_groups = 0.
-- Note: This only checks these six views at the stated level of detail.
SELECT 'Core 2024' AS view_name, COUNT(*) AS duplicate_groups
FROM (
    SELECT governorate
    FROM vw_core_2024_latest
    GROUP BY governorate
    HAVING COUNT(*) > 1
) x
UNION ALL
SELECT 'Annual Production', COUNT(*)
FROM (
    SELECT reference_year
    FROM vw_annual_production_population
    GROUP BY reference_year
    HAVING COUNT(*) > 1
) x
UNION ALL
SELECT 'Governorate Growth', COUNT(*)
FROM (
    SELECT governorate
    FROM vw_governorate_growth_2018_2024
    GROUP BY governorate
    HAVING COUNT(*) > 1
) x
UNION ALL
SELECT 'Production Change', COUNT(*)
FROM (
    SELECT governorate
    FROM vw_governorate_production_change_2022_2024
    GROUP BY governorate
    HAVING COUNT(*) > 1
) x
UNION ALL
SELECT 'Production YoY', COUNT(*)
FROM (
    SELECT governorate, reference_year
    FROM vw_governorate_production_yoy
    GROUP BY governorate, reference_year
    HAVING COUNT(*) > 1
) x
UNION ALL
SELECT 'SDG6', COUNT(*)
FROM (
    SELECT governorate
    FROM vw_sdg6_localization_2023
    GROUP BY governorate
    HAVING COUNT(*) > 1
) x;

-- 05.14 | SQL File 28 — Optional visual inspection of three view outputs
-- Preserved here for reference; disabled in the default QA run.
-- LIMIT without ORDER BY does NOT guarantee which specific rows appear.
/*
SELECT * FROM vw_governorate_production_yoy LIMIT 35;
SELECT * FROM vw_governorate_growth_2018_2024 LIMIT 27;
SELECT * FROM vw_core_2024_latest LIMIT 27;
*/

-- 05.15 | SQL File 29 — 2024 HCWW reconciliation (27 governorates)
-- Historical expected values from prior user-run checks:
-- 27 governorate_rows, 27 unique_governorates, 9404.6000 MCM,
-- 105914499 population, annual produced_per_resident_m3 = 88.79426414.
SELECT
    COUNT(*) AS governorate_rows,
    COUNT(DISTINCT governorate) AS unique_governorates,
    SUM(total_water_produced_mcm) AS total_production_mcm,
    SUM(population_estimate) AS total_population
FROM vw_core_2024_latest;

SELECT
    reference_year,
    produced_mcm,
    population,
    governorates,
    produced_per_resident_m3
FROM vw_annual_production_population
WHERE reference_year = 2024;

-- PASS = no rows outside +/- 0.0001 m3/person/year tolerance.
-- Caveat: non-NULL, nonzero populations should be confirmed separately.
SELECT
    governorate,
    produced_per_resident_m3,
    ROUND(
        total_water_produced_mcm * 1000000
        / population_estimate, 8
    ) AS recalculated_value
FROM vw_core_2024_latest
WHERE ABS(
    produced_per_resident_m3 -
    (total_water_produced_mcm * 1000000 / population_estimate)
) > 0.0001;

-- 05.16 | SQL File 30 — National providers (FY2023/24)
-- Historic 2024: total 11571.6 MCM, HCWW 9404.6 MCM (81.2731%),
-- NUCA 2074.0 (17.9232%), SCA 93.0 (0.8037%).
-- The 'All providers total' row is already an aggregate: DO NOT sum
-- it together with the three provider components.
SELECT
    reference_year,
    fiscal_year,
    provider,
    provider_is_total,
    produced_mcm,
    production_share_of_all_providers_pct
FROM fact_national_provider_2024
WHERE reference_year = 2024
ORDER BY provider_is_total DESC, produced_mcm DESC;

-- END | Reviewed SQL Tabs 10–21 and 25–30; not a replacement for a live database dump.
