-- Build date dimension from the snapshot’s date fields
with d as (
  select scraped_date as date_day from {{ ref('hosts_snapshot') }} where scraped_date is not null
  union
  select month_start   as date_day from {{ ref('hosts_snapshot') }} where month_start is not null
)
select
  date_day::date                                         as date_day,
  extract(isodow from date_day)::int                     as day_of_week,
  to_char(date_day, 'Dy')                                as dow_name_short,
  to_char(date_day, 'Day')                               as dow_name,
  extract(week from date_day)::int                       as week_of_year,
  extract(month from date_day)::int                      as month_num,
  to_char(date_day, 'Mon')                               as month_name_short,
  to_char(date_day, 'Month')                             as month_name,
  extract(quarter from date_day)::int                    as quarter_num,
  extract(year from date_day)::int                       as year
from d
group by 1,2,3,4,5,6,7,8,9,10
