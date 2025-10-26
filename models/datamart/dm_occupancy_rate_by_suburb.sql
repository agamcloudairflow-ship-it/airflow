{{ config(materialized='view') }}
select
  suburb,
  (1 - avg(available_flag)::float)::numeric(6,4) as occupancy_rate
from {{ ref('fact_property_daily') }}
group by 1
