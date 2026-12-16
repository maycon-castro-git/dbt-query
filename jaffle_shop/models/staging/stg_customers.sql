
with source_data as (

    select *
    from {{ ref('raw_customers') }}

),

cleaned as (

    select
        id as customer_id,
        trim(name) as customer_name
    from source_data

)

select * from cleaned


