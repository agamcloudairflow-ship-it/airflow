{{ config(materialized='view') }}
select
  lga_code,
  avg(price)::numeric(12,2) as avg_price
from {{ ref('fact_property_daily') }}
group by 1
