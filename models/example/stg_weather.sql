{{ config(materialized='view') }}

WITH deduped AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY city_id
               ORDER BY time DESC
           ) AS rn
    FROM {{ source('demo', 'weather') }}
)
SELECT
    CITY_ID,
    CITYNAME,
    LAT,
    LON,
    CLOUDS,
    HUMIDITY,
    PRESSURE,
    TEMP,
    TIME,
    WEATHER_ID,
    WEATHER
FROM deduped
WHERE rn = 1