{{ config(materialized='table') }}

SELECT
    o.order_id,
    o.customer_id,
    o.order_status,
    o.order_purchase_timestamp,
    pay.payment_count,
    COALESCE(pay.total_payment_value, 0) AS total_payment_value
FROM {{ ref('stg_orders') }} o
LEFT JOIN {{ ref('int_order_payments_agg') }} pay
    ON o.order_id = pay.order_id