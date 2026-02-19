WITH source AS (
    SELECT * FROM {{ source('olist_raw', 'order_items') }}
)

SELECT
    order_id,
    order_item_id,
    product_id, 
    price, 
    freight_value
FROM source