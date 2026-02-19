{{ config(materialized='table') }}

SELECT
    p.product_id,
    p.product_category_name,
    COUNT(DISTINCT oi.order_id) AS times_ordered,
    SUM(oi.price) AS total_revenue
FROM {{ ref('stg_products') }} p
LEFT JOIN {{ ref('stg_order_items') }} oi
    ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_category_name