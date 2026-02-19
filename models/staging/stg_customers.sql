-- models/staging/stg_customers.sql
WITH source AS (
    SELECT * FROM {{ source('olist_raw', 'customers') }}
)

SELECT
    customer_id,
    customer_city
FROM source