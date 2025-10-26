
with src as (
  select
    "LISTING_ID"::text   as listing_id_txt,
    "HOST_ID"::text      as host_id_txt,
    "SCRAPED_DATE"::text as scraped_txt
  from {{ source('bronze','airbnb_raw') }}
),
parsed as (
  select
    nullif(trim(listing_id_txt),'')::bigint as listing_id,
    nullif(trim(host_id_txt),'')::bigint    as host_id,
    case
      when scraped_txt ~ '^\s*\d{4}-\d{2}-\d{2}' then left(trim(scraped_txt),10)::date
      when scraped_txt ~ '^\s*\d{2}/\d{2}/\d{4}' then to_date(trim(scraped_txt),'DD/MM/YYYY')
      when scraped_txt ~ '^\s*\d{4}/\d{2}/\d{2}' then to_date(trim(scraped_txt),'YYYY/MM/DD')
      else null
    end as scraped_date
  from src
)
select
  listing_id,
  host_id,
  scraped_date,
  date_trunc('month', scraped_date)::date as month_start,
  md5(coalesce(listing_id::text,'') || '|' || coalesce(date_trunc('month', scraped_date)::date::text,'')) as stg_row_key
from parsed
where listing_id   is not null
  and host_id      is not null
  and scraped_date is not null
