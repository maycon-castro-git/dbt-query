select
    location_id,
    tax_rate

from {{ ref('stg_locations') }}

where
    tax_rate < 0
    or tax_rate > 1
