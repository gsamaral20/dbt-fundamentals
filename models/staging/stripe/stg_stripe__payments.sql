select 
        ID as payment_id,
        ORDERID as order_id,
        PAYMENTMETHOD as payment_method,
        STATUS as status,
        round(AMOUNT/100, 2) as amount
    from raw.stripe.payment