with orders as (

    select * from {{ ref('stg_orders') }}

),

payments as (

    select * from {{ ref('stg_payments') }}

),

-- CTE join para seleccionar el status de orders
joined as (

    select
        orders.status,
        payments.payment_method,
        payments.amount

    from payments
    left join orders
        on payments.order_id = orders.order_id

),

final as (

    select
        status,
        payment_method,
        sum(amount) as total_amount --sumamos as cantidades totales

    from joined
    group by status, payment_method --agrupamos

)

select * from final
