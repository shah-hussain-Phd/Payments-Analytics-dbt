with transactions as (

    select *
    from {{ ref('stg_transactions') }}

),

deduplicated as (

    select *
    from (
        select
            *,
            row_number() over (
                partition by transaction_id
                order by created_at desc
            ) as rn
        from transactions
    )
    where rn = 1

),

merchants as (

    select *
    from {{ ref('stg_merchants') }}

)

select
    t.transaction_id,
    t.wallet_id,
    t.merchant_id,
    t.amount_cents,
    t.amount_eur,
    t.currency,
    t.status,
    t.decline_reason,
    t.payment_method,
    t.created_at,
    m.merchant_name,
    m.mcc,
    m.segment as merchant_category,
    m.country as merchant_country

from deduplicated t

left join merchants m
    on t.merchant_id = m.merchant_id