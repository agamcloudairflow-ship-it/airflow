select
  {{ pick_col_from_source('bronze','nsw_lga_code_raw',
       ['lga_code','lga_code_2016','LGA_CODE']) }}::text                                   as lga_code,
  {{ pick_col_from_source('bronze','nsw_lga_code_raw',
       ['lga_name','lga_name_2016','LGA_NAME']) }}::text                                   as lga_name
from {{ source('bronze','nsw_lga_code_raw') }}
