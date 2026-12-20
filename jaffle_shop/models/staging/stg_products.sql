with source_data as (

    select *
    from {{ ref('raw_products') }}

),

cleaned as (

    select
        cast(price as numeric) as price_cents,
        trim(sku) as product_id,
        trim(name) as product_name,
        lower(trim(type)) as product_type,
        cast(price as numeric) / 100 as product_price,
        trim(description) as product_description

    from source_data

)

select * from cleaned
