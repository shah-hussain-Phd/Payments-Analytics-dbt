with september_giftcard as (

    select
        *
    from {{ ref('fct_transactions') }}
    where created_at >= '2025-09-01'
      and created_at < '2025-10-01'
      and merchant_category = 'giftcard'

),

summary as (

    select
        count(*) as transactions,

        round(sum(amount_eur), 2) as total_amount_eur,

        round(avg(amount_eur), 2) as avg_amount_eur,

        round(max(amount_eur), 2) as max_amount_eur,

        sum(
            case
                when amount_eur >= 300 then 1
                else 0
            end
        ) as high_value_transactions,

        round(
            sum(
                case
                    when amount_eur >= 300 then amount_eur
                    else 0
                end
            ),
            2
        ) as high_value_amount_eur,

        sum(
            case
                when status = 'authorized' then 1
                else 0
            end
        ) as authorized_count,

        sum(
            case
                when status = 'declined' then 1
                else 0
            end
        ) as declined_count,

        sum(
            case
                when status = 'refunded' then 1
                else 0
            end
        ) as refunded_count,

        sum(
            case
                when status = 'reversed' then 1
                else 0
            end
        ) as reversed_count

    from september_giftcard

)

select
    *,
    round(
        100.0 * declined_count / nullif(transactions, 0),
        2
    ) as decline_rate_pct
from summary