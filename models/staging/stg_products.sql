
WITH source AS (
    SELECT * FROM {{ source('olist_raw', 'products') }}
)

SELECT
    product_id, 
    product_category_name, 
    product_name_lenght,
FROM source