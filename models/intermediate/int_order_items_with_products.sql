{{ config(materialized='ephemeral') }}

SELECT
    CONCAT(oi.order_id, '-', oi.order_item_id) AS order_item_id,
    oi.order_id,
    oi.product_id,
    oi.price,
    oi.freight_value,
    p.product_category_name
FROM {{ ref('stg_order_items') }} oi
LEFT JOIN {{ ref('stg_products') }} p
    ON oi.product_id = p.product_id