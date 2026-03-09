{{ config(materialized='view') }}

with customer_source as (

    select
        customer_id,
        customer_name,
        customer_email,
        customer_segment,
        customer_status,
        created_date,
        updated_date
    from {{ source('analytics', 'customer_raw') }}

),

deduplicated as (

    select
        customer_id,
        max(customer_name) as customer_name,
        max(customer_email) as customer_email,
        max(customer_segment) as customer_segment,
        max(customer_status) as customer_status,
        max(created_date) as created_date,
        max(updated_date) as updated_date
    from customer_source
    group by customer_id

)

select * from deduplicated