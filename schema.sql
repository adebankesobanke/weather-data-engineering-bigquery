-- =========================================================
-- Weather Data Engineering Project
-- Google BigQuery Schema
-- =========================================================

CREATE OR REPLACE TABLE weather_dataset.weather_table (

    date DATE,

    temperature FLOAT64,

    humidity INT64,

    wind_speed FLOAT64,

    cloud_cover FLOAT64

);