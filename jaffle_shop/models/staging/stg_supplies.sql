with source_data as (

    select *
    from {{ ref('raw_supplies') }}

),

cleaned as (

    select
        cast(cost as numeric) as cost_cents,
        cast(perishable as bool) as is_perishable,
        concat(trim(id), '_', trim(sku)) as supply_key,
        trim(id) as supply_id,
        trim(sku) as product_id,
        trim(name) as supply_name,
        cast(cost as numeric) / 100 as supply_cost

    from source_data

)

select * from cleaned
