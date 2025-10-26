select
  {{ pick_col_from_source('bronze','nsw_lga_suburb_raw',
       ['suburb','suburb_name','Suburb','SUBURB']) }}::text                                 as suburb,
  {{ pick_col_from_source('bronze','nsw_lga_suburb_raw',
       ['postcode','post_code','POSTCODE']) }}::text                                        as postcode,
  {{ pick_col_from_source('bronze','nsw_lga_suburb_raw',
       ['lga_code','lga_code_2016','LGA_CODE']) }}::text                                    as lga_code
from {{ source('bronze','nsw_lga_suburb_raw') }}
