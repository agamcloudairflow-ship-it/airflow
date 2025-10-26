with s as (select * from {{ ref('stg_airbnb_raw') }})
select
  {{ pick_col_from_ref('stg_airbnb_raw', ['listing_id','LISTING_ID','id','listingid']) }}::text as property_id,
  {{ pick_col_from_ref('stg_airbnb_raw', ['host_id','HOST_ID','hostid']) }}::text               as host_id,

  /* suburb/neighbourhood */
  {{ pick_col_from_ref('stg_airbnb_raw', [
      'suburb','SUBURB','neighbourhood','neighbourhood_cleansed','city_suburb'
  ]) }}::text as suburb,

  /* LGA code if present at this level */
  {{ pick_col_from_ref('stg_airbnb_raw', ['lga_code','LGA_CODE','lga_code_2016']) }}::text     as lga_code,

  /* room_type, accommodates, bedrooms, bathrooms with common variants */
  {{ pick_col_from_ref('stg_airbnb_raw', ['room_type','ROOM_TYPE','roomcategory']) }}          as room_type,
  nullif({{ pick_col_from_ref('stg_airbnb_raw', ['accommodates','ACCOMMODATES','guests']) }}, '')::int as accommodates,
  nullif({{ pick_col_from_ref('stg_airbnb_raw', ['bedrooms','BEDROOMS','beds_rooms']) }}, '')::numeric as bedrooms,
  nullif({{ pick_col_from_ref('stg_airbnb_raw', ['bathrooms','BATHROOMS','bathrooms_text']) }}, '')::numeric as bathrooms
from s
