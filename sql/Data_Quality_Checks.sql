USE egypt_water_sustainability_curated_v3;

#Core panel size and unique key
SELECT 
    COUNT(*) AS core_rows,
    COUNT(DISTINCT governorate) AS governorates,
    COUNT(DISTINCT reference_year) AS years,
    COUNT(*) - COUNT(DISTINCT governorate, reference_year) AS duplicate_keys
FROM fact_governorate_water_population;

#Core coverage by year
SELECT 
    reference_year, 
    COUNT(*) AS rows_per_year
FROM fact_governorate_water_population
GROUP BY reference_year
ORDER BY reference_year;

#Calculated HCWW per-capita coverage
SELECT 
    COUNT(*) AS total_rows,
    COUNT(hcww_produced_per_capita_m3_year) AS produced_per_capita_available,
    COUNT(hcww_reported_per_capita_m3_year) AS reported_per_capita_available,
    COUNT(hcww_gap_per_capita_m3_year) AS gap_per_capita_available
FROM fact_governorate_water_population;

#Same-regime YoY coverage
SELECT 
    SUM(CASE WHEN same_regime_yoy_allowed = 1 THEN 1 ELSE 0 END) AS valid_comparisons,
    SUM(CASE WHEN reference_year = 2022 AND reported_water_yoy_pct IS NULL THEN 1 ELSE 0 END) AS blocked_2022_rows,
    SUM(CASE WHEN reference_year = 2018 AND same_regime_yoy_allowed = 1 THEN 1 ELSE 0 END) AS valid_2018_rows
FROM fact_governorate_water_population;

#Confirm no YoY values are populated for the 2022 definition break
SELECT 
    COUNT(*) AS invalid_2022_yoy_values
FROM fact_governorate_water_population
WHERE reference_year = 2022
  AND (reported_water_yoy_pct IS NOT NULL
       OR reported_water_yoy_change_mcm IS NOT NULL
       OR reported_gap_yoy_change_mcm IS NOT NULL
       OR reported_gap_rate_yoy_change_pp IS NOT NULL);

#Weighted gap-rate results for 2022 and 2024
SELECT 
    reference_year,
    ROUND((SUM(reported_water_gap_mcm) / SUM(total_water_produced_mcm)) * 100, 4) AS weighted_gap_rate_pct
FROM fact_governorate_water_population
WHERE reference_year IN (2022, 2024)
GROUP BY reference_year
ORDER BY reference_year;

#Supplementary coverage checks
SELECT 
    survey_year, 
    COUNT(*) AS row_count, 
    SUM(CASE WHEN survey_included = 1 THEN 1 ELSE 0 END) AS included_governorates
FROM fact_wash_household_survey
GROUP BY survey_year
ORDER BY survey_year;

SELECT 
    COUNT(*) AS wash_2021_rows,
    SUM(CASE WHEN survey_included = 1 THEN 1 ELSE 0 END) AS wash_2021_included
FROM fact_wash_household_survey
WHERE survey_year = 2021;

SELECT 
    COUNT(*) AS matched_wash_sdg6_governorates
FROM fact_wash_household_survey w
INNER JOIN fact_sdg6_localization_2023 s ON w.governorate = s.governorate
WHERE w.survey_year = 2021 
  AND w.survey_included = 1 
  AND s.sdg6_score_available = 1;

SELECT COUNT(*) AS sdg6_available 
FROM fact_sdg6_localization_2023 
WHERE sdg6_score_available = 1;

SELECT COUNT(*) AS treated_sewage_years 
FROM fact_national_treated_sewage_2018_2024;

SELECT COUNT(*) AS drainage_reuse_years 
FROM fact_agricultural_drainage_reuse_national_2018_2023;

# اول واخر سنة في جدول اعادة استخدام الصرف الزراعي باستخدام subquery و ORDER BY
SELECT 
    (SELECT year FROM fact_agricultural_drainage_reuse_national_2018_2023 ORDER BY year ASC LIMIT 1) AS first_year,
    (SELECT year FROM fact_agricultural_drainage_reuse_national_2018_2023 ORDER BY year DESC LIMIT 1) AS last_year;

SELECT COUNT(*) AS irrigation_snapshot_rows 
FROM fact_capmas_water_delivery_efficiency_2020;

#FY2024 completeness check
SELECT 
    COUNT(*) AS total_rows,
    COUNT(population_growth_since_2018_pct) AS population_growth_available,
    COUNT(reported_water_gap_rate_pct) AS gap_rate_available
FROM fact_governorate_water_population
WHERE reference_year = 2024;

#Annual gap-rate completeness check
SELECT 
    reference_year,
    COUNT(*) AS row_count,
    COUNT(reported_water_gap_rate_pct) AS non_null_gap_rates,
    SUM(CASE WHEN reported_water_gap_rate_pct IS NULL THEN 1 ELSE 0 END) AS null_gap_rates
FROM fact_governorate_water_population
GROUP BY reference_year
ORDER BY reference_year;

#2024 HCWW provider and Core reconciliation using CTEs
WITH core_2024 AS (
    SELECT 
        SUM(total_water_produced_mcm) AS core_produced_mcm,
        SUM(total_water_reported_mcm) AS core_reported_mcm,
        SUM(reported_water_gap_mcm) AS core_gap_mcm,
        (SUM(reported_water_gap_mcm) / SUM(total_water_produced_mcm)) * 100 AS core_gap_rate_pct
    FROM fact_governorate_water_population
    WHERE reference_year = 2024
),
hcww_provider AS (
    SELECT 
        produced_mcm AS provider_produced_mcm,
        consumed_mcm AS provider_consumed_mcm,
        provider_gap_mcm,
        provider_gap_rate_pct
    FROM fact_national_provider_2024
    WHERE reference_year = 2024
      AND provider_is_total = 0
      AND provider = 'Holding Company for Water and Sewage (HCWW)'
)
SELECT 
    c.core_produced_mcm,
    p.provider_produced_mcm,
    c.core_reported_mcm,
    p.provider_consumed_mcm,
    c.core_gap_mcm,
    p.provider_gap_mcm,
    ROUND(p.provider_gap_mcm - c.core_gap_mcm, 4) AS documented_gap_difference_mcm,
    c.core_gap_rate_pct,
    p.provider_gap_rate_pct
FROM core_2024 c
CROSS JOIN hcww_provider p;
