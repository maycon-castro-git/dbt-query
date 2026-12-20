with orders as (

    select
        order_key,
        customer_id,
        ordered_at,
        subtotal,
        tax_paid,
        order_total
    from {{ ref('stg_orders') }}

),

customer_summary as (

    select
        customer_id,

        count(*) as total_orders,

        min(ordered_at) as first_order_at,
        max(ordered_at) as last_order_at,

        sum(subtotal) as total_net_sales,
        sum(tax_paid) as total_taxes,
        sum(order_total) as total_spent,

        round(avg(order_total), 2) as average_order_value,

        date_diff(
            cast(max(ordered_at) as date),
            cast(min(ordered_at) as date),
            day
        ) as customer_lifespan_days

    from orders

    group by customer_id

)

select * from customer_summary
