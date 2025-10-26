with s as (
  select * from {{ ref('stg_airbnb_raw') }}
)
select
  {{ pick_col_from_ref('stg_airbnb_raw', ['host_id','HOST_ID','hostid']) }}::text          as host_id,
  /* host name can be named many ways */
  {{ pick_col_from_ref('stg_airbnb_raw', ['host_name','HOST_NAME','host','host_full_name']) }} as host_name,
  /* host_since as date/datetime if present */
  {{ pick_col_from_ref('stg_airbnb_raw', ['host_since','HOST_SINCE','host_registered_at']) }} as host_since,
  /* derive last_seen_at from any timestamp we can find, else now() */
  coalesce(
    {{ pick_col_from_ref('stg_airbnb_raw', ['updated_at','UPDATED_AT','last_updated']) }},
    {{ pick_col_from_ref('stg_airbnb_raw', ['ingested_at','INGESTED_AT']) }},
    {{ pick_col_from_ref('stg_airbnb_raw', ['created_at','CREATED_AT']) }},
    now()
  ) as last_seen_at
from s
group by host_id, host_name, host_since, last_seen_at
