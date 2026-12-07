USE egypt_water_sustainability_curated_v3;

#Check loaded row counts across all 13 tables
SELECT 'dim_governorate' AS table_name, COUNT(*) AS rows_loaded FROM dim_governorate
UNION ALL SELECT 'dim_year', COUNT(*) FROM dim_year
UNION ALL SELECT 'fact_governorate_water_population', COUNT(*) FROM fact_governorate_water_population
UNION ALL SELECT 'fact_governorate_reported_yoy_comparable', COUNT(*) FROM fact_governorate_reported_yoy_comparable
UNION ALL SELECT 'fact_wash_household_survey', COUNT(*) FROM fact_wash_household_survey
UNION ALL SELECT 'fact_sdg6_localization_2023', COUNT(*) FROM fact_sdg6_localization_2023
UNION ALL SELECT 'fact_national_provider_2024', COUNT(*) FROM fact_national_provider_2024
UNION ALL SELECT 'fact_national_official_context_2024', COUNT(*) FROM fact_national_official_context_2024
UNION ALL SELECT 'fact_national_treated_sewage_2018_2024', COUNT(*) FROM fact_national_treated_sewage_2018_2024
UNION ALL SELECT 'fact_agricultural_drainage_reuse_national_2018_2023', COUNT(*) FROM fact_agricultural_drainage_reuse_national_2018_2023
UNION ALL SELECT 'fact_agricultural_drainage_reuse_regions_2019_2020', COUNT(*) FROM fact_agricultural_drainage_reuse_regions_2019_2020
UNION ALL SELECT 'fact_capmas_water_delivery_efficiency_2020', COUNT(*) FROM fact_capmas_water_delivery_efficiency_2020
UNION ALL SELECT 'fact_all_provider_consumed_water_2020_2022', COUNT(*) FROM fact_all_provider_consumed_water_2020_2022;

#Yearly coverage check
SELECT 
    reference_year, 
    COUNT(*) AS rows_loaded, 
    COUNT(DISTINCT governorate) AS governorates
FROM fact_governorate_water_population
GROUP BY reference_year
ORDER BY reference_year;
