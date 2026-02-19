{{ config(
    materialized='incremental',
    unique_key='order_item_id',
    on_schema_change='fail'
) }}

-- Note: If you have an existing fct_sales table from Module 02,
-- you may need to run with --full-refresh the first time:
-- dbt run --select fct_sales --full-refresh

SELECT
    oi.order_item_id,
    oi.order_id,
    oi.product_id,
    oi.price,
    oi.freight_value,
    oi.product_category_name,
    o.order_status,
    o.order_purchase_timestamp,
    {{ cents_to_dollars('oi.price') }} AS price_converted
FROM {{ ref('int_order_items_with_products') }} oi
LEFT JOIN {{ ref('stg_orders') }} o
    ON oi.order_id = o.order_id

{% if is_incremental() %}
WHERE o.order_purchase_timestamp > (SELECT MAX(order_purchase_timestamp) FROM {{ this }})
{% endif %}