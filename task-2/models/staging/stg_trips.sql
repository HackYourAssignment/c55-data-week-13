-- Staging model: one row per NYC green taxi trip (January 2024).
-- Renames source columns, adds derived columns, and filters bad rows.
-- Downstream: fct_daily_borough_stats joins this to stg_zones.
SELECT
    {{ dbt_utils.generate_surrogate_key([
        'pickup_datetime', 'dropoff_datetime', 'pickup_location_id',
        'dropoff_location_id', 'fare_amount', 'total_amount', 'passenger_count'
    ]) }} AS trip_id,
    pickup_datetime,
    dropoff_datetime,
    pickup_location_id,
    dropoff_location_id,
    fare_amount,
    tip_amount,
    trip_distance,
    {{ dbt_utils.safe_divide('tip_amount', 'fare_amount') }} AS tip_pct,
    {{ dbt_utils.safe_divide('fare_amount', 'trip_distance') }} AS fare_per_mile,
    CASE
        WHEN payment_type = 1 THEN 'Credit Card'
        WHEN payment_type = 2 THEN 'Cash'
        WHEN payment_type = 3 THEN 'No Charge'
        WHEN payment_type = 4 THEN 'Dispute'
        WHEN payment_type = 5 THEN 'Unknown'
        WHEN payment_type = 6 THEN 'Voided Trip'
        ELSE NULL
    END AS payment_type_label,
    CASE
        WHEN pickup_datetime IS NULL OR dropoff_datetime IS NULL THEN NULL
        ELSE (unix_timestamp(dropoff_datetime) - unix_timestamp(pickup_datetime)) / 60
    END AS trip_duration_minutes
FROM {{ source('nyc_taxi', 'raw_trips') }}
WHERE
    pickup_location_id IS NOT NULL
    AND fare_amount >= 0




