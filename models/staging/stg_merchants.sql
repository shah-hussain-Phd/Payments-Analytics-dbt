with source as (

    select * from {{ source('raw', 'raw_merchants') }}

),

renamed as (

    select
        merchant_id,
        merchant_name,
        cast(mcc as integer) as mcc,
        segment,
        country,
        cast(onboarded_at as timestamp) as onboarded_at
    from source

)

select *
from renamed