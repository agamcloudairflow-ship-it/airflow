{{ config(materialized='table') }}
select distinct suburb as listing_neighbourhood
from {{ ref('silver_properties') }}
where suburb is not null;
