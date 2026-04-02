--{{ config(materialized='incremental') }}

select
    status,
    payment_method,
    total_amount
from {{ ref('int_payments') }}
