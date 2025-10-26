with s as (
  select
    /* property id */
    {{ pick_col_from_ref('stg_airbnb_raw', ['listing_id','LISTING_ID','id','listingid']) }}::text           as property_id,

    /* date column: 'date', 'ds', 'calendar_date', etc. */
    coalesce(
      {{ pick_col_from_ref('stg_airbnb_raw', ['date','DATE','ds','calendar_date']) }},
      /* if no explicit date, try created_at as fallback */
      {{ pick_col_from_ref('stg_airbnb_raw', ['created_at','CREATED_AT']) }}
    ) as ds,

    /* price: strip currency/commas from whichever price field exists */
    regexp_replace(
      coalesce(
        {{ pick_col_from_ref('stg_airbnb_raw', ['price','PRICE','nightly_price','price_nightly']) }}::text,
        '0'
      ),
      '[^0-9\.]',
      '',
      'g'
    )::numeric as price,

    /* availability flag with many variants */
    case
      when coalesce({{ pick_col_from_ref('stg_airbnb_raw', ['available','AVAILABLE','is_available','availability_flag']) }}::text, '') ~* '^(t|true|1|y|yes)$'
        then true
      when coalesce({{ pick_col_from_ref('stg_airbnb_raw', ['availability_30','availability']) }}::text, '') ~ '^[0-9]+$'
        then ({{ pick_col_from_ref('stg_airbnb_raw', ['availability_30','availability']) }}::int > 0)
      else false
    end as is_available
  from {{ ref('stg_airbnb_raw') }}
  /* ensure we keep only rows that actually have a date after coalescing */
  where coalesce(
    {{ pick_col_from_ref('stg_airbnb_raw', ['date','DATE','ds','calendar_date']) }},
    {{ pick_col_from_ref('stg_airbnb_raw', ['created_at','CREATED_AT']) }}
  ) is not null
)
select * from s
