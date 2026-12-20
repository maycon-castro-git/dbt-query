select
    supply_key,
    supply_id,
    supply_cost

from {{ ref('stg_supplies') }}

where supply_cost < 0
