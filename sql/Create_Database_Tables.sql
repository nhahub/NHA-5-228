CREATE DATABASE IF NOT EXISTS egypt_water_sustainability_curated_v3;
USE egypt_water_sustainability_curated_v3;

#Dim Governorate
CREATE TABLE IF NOT EXISTS dim_governorate (
    governorate VARCHAR(100) PRIMARY KEY,
    latitude DECIMAL(10,6),
    longitude DECIMAL(10,6),
    mean_temperature_c_climate_normal DECIMAL(8,3),
    mean_annual_precipitation_mm_climate_normal DECIMAL(10,3)
);

#Dim Year
CREATE TABLE IF NOT EXISTS dim_year (
    reference_year SMALLINT PRIMARY KEY,
    fiscal_year VARCHAR(20) NOT NULL
);

#Fact Governorate Water and Population
CREATE TABLE IF NOT EXISTS fact_governorate_water_population (
    reference_year SMALLINT NOT NULL,
    fiscal_year VARCHAR(20) NOT NULL,
    governorate VARCHAR(100) NOT NULL,
    reported_water_measure_type VARCHAR(40),
    reporting_basis VARCHAR(40),
    water_reporting_regime VARCHAR(80),
    total_water_produced_mcm DECIMAL(18,4),
    total_water_reported_mcm DECIMAL(18,4),
    reported_water_gap_mcm DECIMAL(18,4),
    reported_water_gap_rate_pct DECIMAL(10,4),
    published_water_loss_percentage DECIMAL(10,4),
    population_estimate BIGINT,
    population_reference_date VARCHAR(30),
    population_precision_note VARCHAR(255),
    population_yoy_change_persons BIGINT,
    population_yoy_growth_pct DECIMAL(10,4),
    population_2018_base BIGINT,
    population_change_since_2018_persons BIGINT,
    population_growth_since_2018_pct DECIMAL(10,4),
    population_index_2018_100 DECIMAL(10,4),
    hcww_produced_per_capita_m3_year DECIMAL(12,4),
    hcww_reported_per_capita_m3_year DECIMAL(12,4),
    hcww_gap_per_capita_m3_year DECIMAL(12,4),
    per_capita_reporting_basis VARCHAR(100),
    previous_reference_year SMALLINT,
    same_regime_yoy_allowed TINYINT(1) DEFAULT 0,
    comparison_status VARCHAR(60),
    produced_water_yoy_pct_review_only DECIMAL(10,4),
    reported_water_yoy_pct DECIMAL(10,4),
    reported_water_yoy_change_mcm DECIMAL(18,4),
    reported_gap_yoy_change_mcm DECIMAL(18,4),
    reported_gap_rate_yoy_change_pp DECIMAL(10,4),
    yoy_outlier_flag TINYINT(1) DEFAULT 0,
    yoy_outlier_reason TEXT,
    source_review_flag TINYINT(1) DEFAULT 0,
    source_review_reason TEXT,
    published_rate_difference_pp DECIMAL(10,4),
    published_rate_review_flag TINYINT(1) DEFAULT 0,
    company_cluster VARCHAR(100),
    company_cluster_basis TEXT,
    PRIMARY KEY (governorate, reference_year),
    FOREIGN KEY (governorate) REFERENCES dim_governorate(governorate),
    FOREIGN KEY (reference_year) REFERENCES dim_year(reference_year)
);

#Fact Comparable Reported Water YoY
CREATE TABLE IF NOT EXISTS fact_governorate_reported_yoy_comparable (
    governorate VARCHAR(100) NOT NULL,
    reference_year SMALLINT NOT NULL,
    fiscal_year VARCHAR(20) NOT NULL,
    previous_reference_year SMALLINT NOT NULL,
    water_reporting_regime VARCHAR(80) NOT NULL,
    reported_water_yoy_pct DECIMAL(10,4),
    reported_water_yoy_change_mcm DECIMAL(18,4),
    reported_gap_yoy_change_mcm DECIMAL(18,4),
    reported_gap_rate_yoy_change_pp DECIMAL(10,4),
    comparison_status VARCHAR(60) NOT NULL,
    PRIMARY KEY (governorate, reference_year),
    FOREIGN KEY (governorate) REFERENCES dim_governorate(governorate),
    FOREIGN KEY (reference_year) REFERENCES dim_year(reference_year)
);

#Fact WASH Household Survey
CREATE TABLE IF NOT EXISTS fact_wash_household_survey (
    survey_year SMALLINT NOT NULL,
    governorate VARCHAR(100) NOT NULL,
    improved_drinking_water_source_pct DECIMAL(8,3),
    improved_non_shared_toilet_facility_pct DECIMAL(8,3),
    handwashing_soap_and_water_pct DECIMAL(8,3),
    households_sample_n INT,
    handwashing_location_observed_n INT,
    survey_included TINYINT(1) DEFAULT 0,
    sdg6_role TEXT,
    source VARCHAR(255),
    source_url VARCHAR(1000),
    PRIMARY KEY (survey_year, governorate)
);

#Fact SDG6 Localization 2023
CREATE TABLE IF NOT EXISTS fact_sdg6_localization_2023 (
    governorate VARCHAR(100) PRIMARY KEY,
    official_sdg6_localization_score_2023 DECIMAL(8,3),
    score_status VARCHAR(100),
    report_year SMALLINT NOT NULL,
    score_scale_min DECIMAL(8,3),
    score_scale_max DECIMAL(8,3),
    goal VARCHAR(255),
    indicator_basis TEXT,
    methodology_summary TEXT,
    recommended_use TEXT,
    source VARCHAR(255),
    source_url VARCHAR(1000),
    sdg6_score_available TINYINT(1) DEFAULT 0,
    sdg6_usage_note TEXT,
    FOREIGN KEY (governorate) REFERENCES dim_governorate(governorate)
);

#Fact National Provider 2024
CREATE TABLE IF NOT EXISTS fact_national_provider_2024 (
    reference_year SMALLINT NOT NULL,
    fiscal_year VARCHAR(20) NOT NULL,
    provider VARCHAR(150) NOT NULL,
    produced_mcm DECIMAL(18,4),
    consumed_mcm DECIMAL(18,4),
    station_count INT,
    grain VARCHAR(80),
    usage_note TEXT,
    verified_official_table_url VARCHAR(1000),
    provider_is_total TINYINT(1) DEFAULT 0,
    production_share_of_all_providers_pct DECIMAL(10,4),
    provider_gap_mcm DECIMAL(18,4),
    provider_gap_rate_pct DECIMAL(10,4),
    PRIMARY KEY (provider, reference_year)
);

#Fact National Official Context 2024
CREATE TABLE IF NOT EXISTS fact_national_official_context_2024 (
    fiscal_year VARCHAR(20) NOT NULL,
    geography VARCHAR(100) NOT NULL,
    indicator VARCHAR(255) NOT NULL,
    value DECIMAL(18,4),
    unit VARCHAR(100),
    scope VARCHAR(255),
    status VARCHAR(100),
    source_url VARCHAR(1000),
    note TEXT,
    analysis_grain VARCHAR(100),
    PRIMARY KEY (fiscal_year, geography, indicator)
);

#Fact National Treated Sewage 2018-2024
CREATE TABLE IF NOT EXISTS fact_national_treated_sewage_2018_2024 (
    fiscal_year VARCHAR(20) PRIMARY KEY,
    reference_year SMALLINT NOT NULL,
    treated_sewage_mcm DECIMAL(18,4),
    collective_sewage_mcm DECIMAL(18,4),
    treated_to_collective_pct DECIMAL(10,4),
    sewage_station_count INT,
    source_url VARCHAR(1000),
    source_table VARCHAR(100),
    unit VARCHAR(100),
    geography VARCHAR(100),
    grain VARCHAR(100),
    source VARCHAR(255),
    source_note TEXT
);

#Fact Agricultural Drainage Reuse National 2018-2023
CREATE TABLE IF NOT EXISTS fact_agricultural_drainage_reuse_national_2018_2023 (
    year SMALLINT PRIMARY KEY,
    agricultural_drainage_reuse_mcm DECIMAL(18,4),
    source VARCHAR(255),
    source_url VARCHAR(1000),
    note TEXT,
    unit VARCHAR(30),
    geography VARCHAR(100),
    grain VARCHAR(100)
);

#Fact Agricultural Drainage Reuse Regions 2019-2020
CREATE TABLE IF NOT EXISTS fact_agricultural_drainage_reuse_regions_2019_2020 (
    region VARCHAR(100) NOT NULL,
    fiscal_year VARCHAR(20) NOT NULL,
    agricultural_drainage_reuse_mcm DECIMAL(18,4),
    source VARCHAR(255),
    source_url VARCHAR(1000),
    unit VARCHAR(30),
    is_total TINYINT(1) DEFAULT 0,
    regional_share_pct DECIMAL(10,4),
    PRIMARY KEY (region, fiscal_year)
);

#Fact CAPMAS Water Delivery Efficiency 2020
CREATE TABLE IF NOT EXISTS fact_capmas_water_delivery_efficiency_2020 (
    reference_year SMALLINT NOT NULL,
    measure_type VARCHAR(100) NOT NULL,
    crop_group VARCHAR(100),
    crop_or_system VARCHAR(150),
    irrigation_system VARCHAR(100),
    value_pct DECIMAL(8,3),
    unit VARCHAR(30),
    source VARCHAR(255),
    source_url VARCHAR(1000),
    source_table VARCHAR(100),
    source_page SMALLINT,
    method_note TEXT
);

#Fact All Provider Consumed Water 2020-2022
CREATE TABLE IF NOT EXISTS fact_all_provider_consumed_water_2020_2022 (
    reference_year SMALLINT PRIMARY KEY,
    fiscal_year VARCHAR(20) NOT NULL,
    produced_mcm DECIMAL(18,4),
    consumed_mcm DECIMAL(18,4),
    scope VARCHAR(100),
    source_table VARCHAR(100),
    source_url VARCHAR(1000),
    consumed_yoy_pct DECIMAL(10,4)
);

# Indexes For Performance
CREATE INDEX idx_core_year ON fact_governorate_water_population(reference_year);
CREATE INDEX idx_core_cluster_year ON fact_governorate_water_population(company_cluster, reference_year);
CREATE INDEX idx_yoy_year ON fact_governorate_reported_yoy_comparable(reference_year);
CREATE INDEX idx_wash_governorate ON fact_wash_household_survey(governorate);
CREATE INDEX idx_irrigation_measure ON fact_capmas_water_delivery_efficiency_2020(measure_type);
