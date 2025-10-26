{% snapshot hosts_snapshot %}
{{
  config(
    target_schema='silver',
    unique_key='stg_row_key',
    strategy='timestamp',
    updated_at='scraped_date',
    invalidate_hard_deletes=false
  )
}}
select *
from {{ ref('stg_airbnb_raw') }}
{% endsnapshot %}
