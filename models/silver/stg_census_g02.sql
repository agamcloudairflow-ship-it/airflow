select
  {{ pick_col_from_source('bronze','census_g02_raw',
       ['lga_code','lga_code_2016','LGA_CODE','LGA_CODE_2016']) }}::text                   as lga_code,
  {{ pick_col_from_source('bronze','census_g02_raw',
       ['lga_name','lga_name_2016','LGA_NAME','LGA_NAME_2016']) }}::text                   as lga_name,
  {{ pick_col_from_source('bronze','census_g02_raw',
       ['avg_household_size','Average_Household_Size','avg_hhold_size']) }}::numeric       as avg_household_size,
  {{ pick_col_from_source('bronze','census_g02_raw',
       ['weekly_income_median','Median_Weekly_Income','weekly_income']) }}::numeric        as weekly_income_median
from {{ source('bronze','census_g02_raw') }}
