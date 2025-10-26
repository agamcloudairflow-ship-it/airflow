{{ config(materialized='table') }}
select distinct room_type
from {{ ref('silver_properties') }}
where room_type is not null;
