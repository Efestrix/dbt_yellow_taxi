{{ config(materialized='view') }}

-- ==============================================================================
-- STAGING MODEL: stg_taxi_zones
-- Vrstva: Staging (Číselník zón)
-- ==============================================================================

WITH source_data AS (
    SELECT * FROM {{ source('raw', 'nyc_yellow_taxi') }}
)

SELECT
    VendorID,
    tpep_pickup_datetime,
    tpep_dropoff_datetime,
    passenger_count,
    trip_dsit
FROM source_data
