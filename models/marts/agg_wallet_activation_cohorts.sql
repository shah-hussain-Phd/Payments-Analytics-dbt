with wallets as (

    select
        wallet_id,
        created_at,
        date_trunc('month', created_at) as cohort_month
    from {{ ref('stg_wallets') }}

),

activated_wallets as (

    select distinct
        w.wallet_id
    from wallets w
    inner join {{ ref('fct_transactions') }} t
        on w.wallet_id = t.wallet_id
        and t.status = 'authorized'
        and t.created_at >= w.created_at
        and t.created_at < w.created_at + interval '30 days'

),

cohort_summary as (

    select
        w.cohort_month,
        count(*) as wallets_created,
        count(a.wallet_id) as wallets_activated
    from wallets w
    left join activated_wallets a
        on w.wallet_id = a.wallet_id
    group by 1

)

select
    cohort_month,
    wallets_created,
    wallets_activated,
    round(
        100.0 * wallets_activated / nullif(wallets_created, 0),
        2
    ) as activation_rate_pct
from cohort_summary
order by cohort_month