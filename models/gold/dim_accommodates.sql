{{ config(materialized='table') }}
select distinct accommodates
from {{ ref('silver_properties') }}
where accommodates is not null;
