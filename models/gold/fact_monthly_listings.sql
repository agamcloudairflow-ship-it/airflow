{{ config(materialized='table') }}

with base as (
  select
    p.property_id::text   as listing_id,
    p.host_id::text       as host_id,
    date_trunc('month', c.ds)::date as month_start,
    c.price::numeric      as price
  from {{ ref('silver_properties') }} p
  join {{ ref('silver_calendar_daily') }} c
    on p.property_id = c.property_id
  where c.ds is not null
)
select
  listing_id,
  host_id,
  month_start,
  avg(price) as avg_price,
  count(*)   as day_count
from base
group by listing_id, host_id, month_start;
