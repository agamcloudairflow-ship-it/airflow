{{ config(materialized='table') }}
select true  as is_superhost
union all
select false as is_superhost;
