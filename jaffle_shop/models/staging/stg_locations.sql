with source_data as (

    select *
    from {{ ref('raw_stores') }}

),

cleaned as (

    select
        cast(opened_at as date) as opened_date,
        cast(tax_rate as numeric) as tax_rate,
        trim(id) as location_id,
        trim(name) as location_name

    from source_data

)

select * from cleaned
