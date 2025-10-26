{{ config(materialized='table') }}
select distinct bedrooms
from {{ ref('silver_properties') }};
