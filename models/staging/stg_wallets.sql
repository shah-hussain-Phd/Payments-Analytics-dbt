with source as (

    select * from {{ source('raw', 'raw_wallets') }}

),

renamed as (

    select
        wallet_id,
        member_id,
        country,
        onboarding_method,
        marketing_channel,
        status,
        cast(created_at as timestamp) as created_at
    from source

)

select *
from renamed