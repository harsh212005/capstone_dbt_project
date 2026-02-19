WITH source AS (
    SELECT * FROM {{ source('olist_raw', 'payments') }}
)

SELECT
    order_id, 
    payment_sequential, 
    payment_type, 
    payment_value
FROM source