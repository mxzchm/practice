WITH delivery_delays AS (
    SELECT
        CAST(orders.order_delivered_customer_date AS DATE) - CAST(orders.order_estimated_delivery_date AS DATE) AS delay_days,
        order_reviews.review_score
    FROM orders
    JOIN order_reviews
        ON orders.order_id = order_reviews.order_id
    WHERE
        orders.order_status = 'delivered' AND
        orders.order_delivered_customer_date IS NOT NULL
)

SELECT
    CASE
        WHEN delay_days <= 0 THEN '0 дней'
        WHEN delay_days <= 3 THEN '1-3 дня'
        WHEN delay_days <= 7 THEN '4-7 дней'
        WHEN delay_days <= 14 THEN '8-14 дней'
        ELSE 'больше 14 дней'
    END AS delay_group,
    COUNT(*) AS reviews_count,
    ROUND(AVG(review_score), 2) AS avg_review_score,
    ROUND(
        AVG(
            CASE
                WHEN review_score <= 2
                    THEN 1
                ELSE 0
            END
        ), 4
    ) AS bad_share
FROM delivery_delays
GROUP BY delay_group
ORDER BY delay_group;