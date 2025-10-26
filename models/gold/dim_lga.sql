-- If your staging code has different names, adjust here
select *
from {{ ref('stg_nsw_lga_code') }}
