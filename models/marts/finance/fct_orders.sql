with orders as (
    select * from {{ref('stg_jaffle_shop__orders')}}
),

payments as (
    select * from {{ref('stg_stripe__payments')}}
),

payment_orders as (
    select 
        order_id,
        sum(case when status = 'success' then amount end) as amount
    from payments
    group by order_id

),
final as (
    select 
        o.order_id, 
        o.customer_id,
        p.amount
    from orders as o 
    left join payment_orders as p using(order_id)
)

select * from final