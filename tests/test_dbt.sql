{{
    config(
        materialized='incremental',
        unique_key='order_id'
    )
}}

WITH raw_orders AS (
    SELECT 
        id AS order_id,
        user_id,
        order_date,
        status,
        updated_at
    FROM {{ source('raw_source', 'orders') }} -- Replace with your actual source definition
)

SELECT * FROM raw_orders

{% if is_incremental() %}
    -- This filter will only be applied on an incremental run
    WHERE updated_at >= (SELECT MAX(updated_at) FROM {{ this }})
{% endif %}
