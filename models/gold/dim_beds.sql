{{ config(materialized='table') }}
select distinct beds
from {{ ref('silver_properties') }};
