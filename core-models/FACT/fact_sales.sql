{{ config(materialized='view') }}

with sales_source as (

    select
        order_id,
        customer_id,
        product_id,
        order_date,
        quantity,
        unit_price,
        total_amount
    from {{ source('analytics', 'sales_raw') }}

),

enriched as (

    select
        s.order_id,
        s.customer_id,
        s.product_id,
        s.order_date,
        s.quantity,
        s.unit_price,
        s.total_amount,
        d.customer_segment
    from sales_source s
    left join {{ ref('dim_customer') }} d
        on s.customer_id = d.customer_id

)

select * from enriched