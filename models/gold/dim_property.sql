-- Pass-through property attributes from your silver model
-- (adjust the column list to match silver_properties)
select
  listing_id::bigint       as property_id,
  *
from {{ ref('silver_properties') }}
