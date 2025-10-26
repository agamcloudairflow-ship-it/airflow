{% snapshot properties_snapshot %}
{{
  config(
    target_schema='silver',
    unique_key='property_id',
    strategy='check',
    check_cols=['host_id','suburb','lga_code','room_type','accommodates','bedrooms','bathrooms']
  )
}}
select * from {{ ref('silver_properties') }}
{% endsnapshot %}
