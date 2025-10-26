{{ config(materialized='table') }}
select distinct bathrooms_text
from {{ ref('silver_properties') }}
where bathrooms_text is not null;
