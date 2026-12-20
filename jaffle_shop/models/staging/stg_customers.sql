with source_data as (

    select *
    from {{ ref('raw_customers') }}

),

cleaned as (

    select
        cast(id as string) as customer_id,
        nullif(trim(name), '') as customer_name
    from source_data

)

select
    customer_id,
    customer_name
from cleaned
