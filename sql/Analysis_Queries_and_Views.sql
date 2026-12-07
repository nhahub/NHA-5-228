USE egypt_water_sustainability_curated_v3;

# حذف الـ Views القديمة الخاصة بالفجوة عشان التحليل معتمد على الانتاج
DROP VIEW IF EXISTS vw_annual_weighted_gap_rate;
DROP VIEW IF EXISTS vw_annual_median_gap_rate;
DROP VIEW IF EXISTS vw_annual_median_analysis_unit_gap_rate;
DROP VIEW IF EXISTS vw_reported_yoy_comparable;

#Drop active views before recreating
DROP VIEW IF EXISTS vw_core_2024_latest;
DROP VIEW IF EXISTS vw_annual_production_population;
DROP VIEW IF EXISTS vw_governorate_production_yoy;
DROP VIEW IF EXISTS vw_governorate_growth_2018_2024;
DROP VIEW IF EXISTS vw_governorate_production_change_2022_2024;
DROP VIEW IF EXISTS vw_sdg6_localization_2023;
DROP VIEW IF EXISTS vw_national_provider_share_2024;
DROP VIEW IF EXISTS vw_treated_sewage_trend;
DROP VIEW IF EXISTS vw_drainage_reuse_national;
DROP VIEW IF EXISTS vw_drainage_reuse_regions;
DROP VIEW IF EXISTS vw_irrigation_efficiency_2020;

#Annual Production and Population KPI View
CREATE VIEW vw_annual_production_population AS
SELECT 
    reference_year,
    SUM(total_water_produced_mcm) AS produced_mcm,
    SUM(population_estimate) AS population,
    COUNT(*) AS governorates,
    (SUM(total_water_produced_mcm) * 1000000) / SUM(population_estimate) AS produced_per_resident_m3
FROM fact_governorate_water_population
GROUP BY reference_year;

#2024 Governorate Snapshot View
CREATE VIEW vw_core_2024_latest AS
SELECT 
    governorate, 
    reference_year, 
    fiscal_year,
    total_water_produced_mcm, 
    population_estimate,
    (total_water_produced_mcm * 1000000) / population_estimate AS produced_per_resident_m3
FROM fact_governorate_water_population
WHERE reference_year = 2024;

#Governorate Production YoY View Using Left Join
# ربطنا الجدول بنفسه على السنة الي قبلها عشان نحسب نسبة التغير السنوي في الانتاج
CREATE VIEW vw_governorate_production_yoy AS
SELECT 
    f.governorate, 
    f.reference_year, 
    f.fiscal_year, 
    f.total_water_produced_mcm,
    ((f.total_water_produced_mcm / prev.total_water_produced_mcm) - 1) * 100 AS production_yoy_pct
FROM fact_governorate_water_population f
LEFT JOIN fact_governorate_water_population prev 
    ON f.governorate = prev.governorate 
    AND f.reference_year = prev.reference_year + 1;

#Governorate Growth 2018 vs 2024 View Using Inner Join
CREATE VIEW vw_governorate_growth_2018_2024 AS
SELECT 
    y24.governorate,
    ((y24.total_water_produced_mcm / y18.total_water_produced_mcm) - 1) * 100 AS production_growth_pct,
    ((y24.population_estimate / y18.population_estimate) - 1) * 100 AS population_growth_pct,
    ((y24.total_water_produced_mcm / y18.total_water_produced_mcm) - (y24.population_estimate / y18.population_estimate)) * 100 AS growth_lag_pp,
    (y24.total_water_produced_mcm * 1000000) / y24.population_estimate AS produced_per_resident_m3_2024
FROM fact_governorate_water_population y18
INNER JOIN fact_governorate_water_population y24 
    ON y18.governorate = y24.governorate
WHERE y18.reference_year = 2018 
  AND y24.reference_year = 2024;

#Governorate Production Change 2022 vs 2024 View
CREATE VIEW vw_governorate_production_change_2022_2024 AS
SELECT 
    a.governorate,
    a.total_water_produced_mcm AS produced_2022_mcm,
    b.total_water_produced_mcm AS produced_2024_mcm,
    ((b.total_water_produced_mcm / a.total_water_produced_mcm) - 1) * 100 AS production_change_pct
FROM fact_governorate_water_population a
INNER JOIN fact_governorate_water_population b 
    ON a.governorate = b.governorate
WHERE a.reference_year = 2022 
  AND b.reference_year = 2024;

#SDG6 Localization 2023 View
CREATE VIEW vw_sdg6_localization_2023 AS
SELECT * FROM fact_sdg6_localization_2023;

#National Provider Share 2024 View
CREATE VIEW vw_national_provider_share_2024 AS
SELECT 
    provider, 
    produced_mcm, 
    production_share_of_all_providers_pct
FROM fact_national_provider_2024
WHERE provider_is_total = 0;

#Treated Sewage Trend View
CREATE VIEW vw_treated_sewage_trend AS
SELECT * FROM fact_national_treated_sewage_2018_2024;

#Drainage Reuse National View
CREATE VIEW vw_drainage_reuse_national AS
SELECT * FROM fact_agricultural_drainage_reuse_national_2018_2023;

#Drainage Reuse Regions View
CREATE VIEW vw_drainage_reuse_regions AS
SELECT * FROM fact_agricultural_drainage_reuse_regions_2019_2020
WHERE is_total = 0;

#Irrigation Efficiency 2020 View
CREATE VIEW vw_irrigation_efficiency_2020 AS
SELECT * FROM fact_capmas_water_delivery_efficiency_2020;

#FQ1 Top 10 governorates by water production in 2024
SELECT * FROM vw_core_2024_latest
ORDER BY total_water_produced_mcm DESC
LIMIT 10;

#FQ2 Annual production and production YoY trends (2018-2024)
SELECT * FROM vw_annual_production_population
ORDER BY reference_year;

SELECT 
    reference_year, 
    AVG(production_yoy_pct) AS mean_governorate_production_yoy_pct
FROM vw_governorate_production_yoy
WHERE reference_year > 2018
GROUP BY reference_year
ORDER BY reference_year;

#FQ3 Production growth vs population growth by governorate
SELECT * FROM vw_governorate_growth_2018_2024
ORDER BY growth_lag_pp;

#FQ4 Produced water per resident (national trend and 2024 governorate ranking)
SELECT 
    reference_year, 
    produced_per_resident_m3
FROM vw_annual_production_population
ORDER BY reference_year;

SELECT 
    governorate, 
    produced_per_resident_m3
FROM vw_core_2024_latest
ORDER BY produced_per_resident_m3 DESC;

#FQ5 Household WASH 2021 and SDG6 localization 2023
SELECT 
    governorate, 
    improved_drinking_water_source_pct,
    improved_non_shared_toilet_facility_pct, 
    handwashing_soap_and_water_pct,
    households_sample_n
FROM fact_wash_household_survey
WHERE survey_year = 2021 
  AND survey_included = 1
ORDER BY governorate;

SELECT 
    governorate, 
    official_sdg6_localization_score_2023
FROM vw_sdg6_localization_2023
WHERE sdg6_score_available = 1
ORDER BY governorate;

#FQ6 National treated sewage and agricultural drainage reuse
SELECT 
    fiscal_year, 
    treated_sewage_mcm, 
    collective_sewage_mcm, 
    treated_to_collective_pct
FROM vw_treated_sewage_trend
ORDER BY reference_year;

SELECT 
    year, 
    agricultural_drainage_reuse_mcm
FROM vw_drainage_reuse_national
ORDER BY year;

SELECT 
    region, 
    agricultural_drainage_reuse_mcm
FROM vw_drainage_reuse_regions
ORDER BY agricultural_drainage_reuse_mcm DESC;

#FQ7 Governorates below national ratio and lagging population growth
SELECT g.*
FROM vw_governorate_growth_2018_2024 g
INNER JOIN vw_annual_production_population n ON n.reference_year = 2024
WHERE g.growth_lag_pp < 0 
  AND g.produced_per_resident_m3_2024 < n.produced_per_resident_m3
ORDER BY g.growth_lag_pp;

#FQ8 Governorate production changes from 2022 to 2024
SELECT * FROM vw_governorate_production_change_2022_2024
ORDER BY production_change_pct;

#FQ9 National provider production share in 2024
SELECT * FROM vw_national_provider_share_2024
ORDER BY produced_mcm DESC;

#FQ2 National Production Growth YoY
SELECT 
    curr.reference_year,
    curr.produced_mcm,
    ROUND(((curr.produced_mcm / prev.produced_mcm) - 1) * 100, 2) AS national_production_yoy_pct
FROM vw_annual_production_population curr
LEFT JOIN vw_annual_production_population prev 
    ON curr.reference_year = prev.reference_year + 1
ORDER BY curr.reference_year;

#Final Data Quality Check
SELECT 
    reference_year,
    COUNT(*) AS total_rows,
    COUNT(DISTINCT governorate) AS governorates,
    SUM(CASE WHEN total_water_produced_mcm IS NULL THEN 1 ELSE 0 END) AS missing_production,
    SUM(CASE WHEN population_estimate IS NULL THEN 1 ELSE 0 END) AS missing_population
FROM fact_governorate_water_population
GROUP BY reference_year
ORDER BY reference_year;

#Final Relationship Check
SELECT 
    COUNT(*) AS total_rows,
    SUM(CASE WHEN d.governorate IS NULL THEN 1 ELSE 0 END) AS unmatched_governorates,
    SUM(CASE WHEN y.reference_year IS NULL THEN 1 ELSE 0 END) AS unmatched_years
FROM fact_governorate_water_population f
LEFT JOIN dim_governorate d ON f.governorate = d.governorate
LEFT JOIN dim_year y ON f.reference_year = y.reference_year;

#Check Dimension Keys
SELECT 
    'Governorates' AS dimension_name,
    COUNT(*) AS total_rows,
    COUNT(DISTINCT governorate) AS unique_keys
FROM dim_governorate
UNION ALL
SELECT 
    'Years',
    COUNT(*),
    COUNT(DISTINCT reference_year)
FROM dim_year;
