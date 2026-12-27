SELECT
    CASE
        WHEN orders.order_delivered_customer_date IS NULL
            THEN 'нет даты доставки'
        WHEN CAST(orders.order_delivered_customer_date AS DATE) > CAST(orders.order_estimated_delivery_date AS DATE)
            THEN 'с опозданием'
        ELSE 'вовремя'
    END AS delivery,
    order_reviews.review_comment_message AS comment
FROM orders
JOIN order_reviews
    ON orders.order_id = order_reviews.order_id
WHERE
    order_reviews.review_score <= 2 AND
    order_reviews.review_comment_message IS NOT NULL;