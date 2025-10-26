select
  {{ pick_col_from_source('bronze','census_g01_raw',
       ['lga_code','lga_code_2016','lga_code_2011','LGA_CODE','LGA_CODE_2016']) }}::text  as lga_code,
  {{ pick_col_from_source('bronze','census_g01_raw',
       ['lga_name','lga_name_2016','LGA_NAME','LGA_NAME_2016']) }}::text                  as lga_name,
  {{ pick_col_from_source('bronze','census_g01_raw',
       ['median_age','Median_Age','median_age_persons']) }}::numeric                       as median_age,
  {{ pick_col_from_source('bronze','census_g01_raw',
       ['total_persons','Total_Persons','persons_total']) }}::numeric                      as total_persons
from {{ source('bronze','census_g01_raw') }}
