select
    month,
    merchant_category,
    net_revenue
from {{ ref('agg_monthly_revenue') }}
order by month, merchant_category