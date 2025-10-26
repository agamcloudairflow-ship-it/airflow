{{ config(materialized='table') }}
with x as (
  select nullif(regexp_replace(price::text,'[^0-9\.]','','g'),'')::numeric as price
  from {{ ref('stg_airbnb_raw') }}
)
select distinct
  case when price is null then 'unknown'
       when price < 100 then 'low'
       when price < 250 then 'medium'
       else 'high' end as price_bucket;
