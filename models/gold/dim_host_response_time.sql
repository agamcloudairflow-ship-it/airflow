{{ config(materialized='table') }}
select distinct host_response_time
from {{ ref('silver_hosts') }};
