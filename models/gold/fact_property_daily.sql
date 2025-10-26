-- Simple daily fact built off the snapshot.
-- Extend with metrics once your silver layers are stable.
select
  s.listing_id::bigint  as property_id,
  coalesce(s.scraped_date, s.month_start)::date as date_day,
  s.host_id::bigint     as host_id
from {{ ref('hosts_snapshot') }} s
where coalesce(s.scraped_date, s.month_start) is not null
