{{ config(materialized='ephemeral') }}

SELECT
    order_id,
    COUNT(*) AS payment_count,
    SUM(payment_value) AS total_payment_value
FROM {{ ref('stg_payments') }}
GROUP BY order_id