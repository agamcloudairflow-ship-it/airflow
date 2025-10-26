{{ config(materialized='table') }}
select
  listing_id::bigint      as property_id,
  host_id::text           as host_id,
  suburb                  as suburb,
  lga_code                as lga_code,
  property_type,
  room_type,
  accommodates::int       as accommodates,
  bedrooms::int           as bedrooms,
  beds::int               as beds,
  bathrooms_text
from {{ ref('silver_properties') }};
