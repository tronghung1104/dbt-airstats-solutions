-- Validate snapshot captured the closure of Los Angeles County Sheriff's Department Heliport
WITH airport_history AS (
    SELECT * FROM {{ ref('scd_silver_airports') }}
)

SELECT *
FROM airport_history
WHERE airport_ident = '01CN'
ORDER BY dbt_valid_from
