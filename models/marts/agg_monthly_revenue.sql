select
    date_trunc('month', created_at) as month,
    merchant_category,
    sum(
        case
            when status = 'authorized' then amount_eur
           when status in ('refunded', 'reversed') then -amount_eur
            else 0
        end
    ) as net_revenue
from {{ ref('fct_transactions') }}
group by 1, 2
order by 1, 2