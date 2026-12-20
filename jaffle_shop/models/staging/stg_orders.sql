with orders_2023 as (

    select
        id,
        customer,
        ordered_at,
        store_id as location_id,
        subtotal,
        tax_paid,
        order_total,
        2023 as source_year
    from {{ ref('raw_orders_2023') }}

),

orders_2024 as (

    select
        id,
        customer,
        ordered_at,
        store_id as location_id,
        subtotal,
        tax_paid,
        order_total,
        2024 as source_year
    from {{ ref('raw_orders_2024') }}

),

combined as (

    select * from orders_2023

    union all

    select * from orders_2024

),

    data_tests:
      - dbt_utils.expression_is_true:
          expression: "order_total_cents = subtotal_cents + tax_paid_cents"

cleaned as (

    select
        concat(
            cast(source_year as string),
            '_',
            cast(id as string)
        ) as order_key,

        id as order_id,
        customer as customer_id,
        store_id as location_id,
        ordered_at,
        cast(ordered_at as date) as order_date,
        cast(subtotal as numeric) / 100 as subtotal,
        cast(tax_paid as numeric) / 100 as tax_paid,
        cast(order_total as numeric) / 100 as order_total,
        source_year

    from combined

)

select * from cleaned
