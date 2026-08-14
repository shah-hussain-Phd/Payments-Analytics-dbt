select
    cohort_month,
    wallets_created,
    wallets_activated,
    activation_rate_pct
from {{ ref('agg_wallet_activation_cohorts') }}
order by cohort_month