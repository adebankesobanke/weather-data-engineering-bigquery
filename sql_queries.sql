-- =========================================================
-- Weather Data Engineering Project
-- BigQuery SQL Analysis
-- =========================================================


-- =========================================================
-- 1. View Sample Data
-- =========================================================

SELECT *
FROM weather_dataset.weather_table
LIMIT 10;


-- =========================================================
-- 2. Count Total Records
-- =========================================================

SELECT COUNT(*) AS total_records
FROM weather_dataset.weather_table;


-- =========================================================
-- 3. Average Temperature
-- =========================================================

SELECT
    AVG(temperature) AS average_temperature
FROM weather_dataset.weather_table;


-- =========================================================
-- 4. Maximum Temperature
-- =========================================================

SELECT
    MAX(temperature) AS highest_temperature
FROM weather_dataset.weather_table;


-- =========================================================
-- 5. Minimum Temperature
-- =========================================================

SELECT
    MIN(temperature) AS lowest_temperature
FROM weather_dataset.weather_table;


-- =========================================================
-- 6. Average Humidity
-- =========================================================

SELECT
    AVG(humidity) AS average_humidity
FROM weather_dataset.weather_table;


-- =========================================================
-- 7. Highest Wind Speed
-- =========================================================

SELECT
    MAX(wind_speed) AS highest_wind_speed
FROM weather_dataset.weather_table;


-- =========================================================
-- 8. Average Cloud Cover
-- =========================================================

SELECT
    AVG(cloud_cover) AS average_cloud_cover
FROM weather_dataset.weather_table;


-- =========================================================
-- 9. Daily Weather Summary
-- =========================================================

SELECT

    date,

    AVG(temperature) AS avg_temperature,

    AVG(humidity) AS avg_humidity,

    AVG(wind_speed) AS avg_wind_speed

FROM weather_dataset.weather_table

GROUP BY date

ORDER BY date;


-- =========================================================
-- 10. Hottest Day
-- =========================================================

SELECT

    date,

    temperature

FROM weather_dataset.weather_table

ORDER BY temperature DESC

LIMIT 1;


-- =========================================================
-- 11. Windiest Day
-- =========================================================

SELECT

    date,

    wind_speed

FROM weather_dataset.weather_table

ORDER BY wind_speed DESC

LIMIT 1;


-- =========================================================
-- 12. Data Validation
-- =========================================================

SELECT

    COUNT(*) AS total_rows,

    COUNT(temperature) AS temperature_records,

    COUNT(humidity) AS humidity_records,

    COUNT(wind_speed) AS wind_speed_records,

    COUNT(cloud_cover) AS cloud_cover_records

FROM weather_dataset.weather_table;