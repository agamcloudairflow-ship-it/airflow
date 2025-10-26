{{ config(materialized='view') }}

with raw as (
  select *
  from {{ ref('hosts_snapshot') }}
),

dedup as (
  -- keep latest row per stg_row_key
  select distinct on (stg_row_key)
         stg_row_key,
         host_id,
         listing_id,
         scraped_date,
         month_start
  from raw
  order by stg_row_key, scraped_date desc
)

select
  host_id,
  min(scraped_date) over (partition by host_id) as first_seen_date,
  max(scraped_date) over (partition by host_id) as last_seen_date,
  count(distinct listing_id) over (partition by host_id) as listing_count
from dedup;
