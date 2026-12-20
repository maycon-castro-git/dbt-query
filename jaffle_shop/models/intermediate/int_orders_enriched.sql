with orders as (

    select * from {{ ref('stg_orders') }}

),

customers as (

    select * from {{ ref('stg_customers') }}

),

locations as (

    select * from {{ ref('stg_locations') }}

),

enriched as (

    select
        orders.*,
        customers.customer_name,
        locations.location_name,

        extract(year from orders.ordered_at) as order_year,
        extract(month from orders.ordered_at) as order_month,
        extract(hour from orders.ordered_at) as order_hour,
        extract(dayofweek from orders.ordered_at) as order_day_of_week,

        safe_divide(
            orders.tax_paid,
            orders.subtotal
        ) as tax_rate

    from orders

    left join customers
        on orders.customer_id = customers.customer_id

    left join locations
        on orders.location_id = locations.location_id

)

select * from enriched
