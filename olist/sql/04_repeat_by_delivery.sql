WITH customer_orders AS (
    SELECT
        CASE
            WHEN CAST(orders.order_delivered_customer_date AS DATE) > CAST(orders.order_estimated_delivery_date AS DATE)
                THEN 'late'
            ELSE 'on_time'
        END AS delivery,
        orders.order_purchase_timestamp AS purchased_at,
        LEAD(orders.order_purchase_timestamp) OVER customer_history AS next_purchased_at,
        ROW_NUMBER() OVER customer_history AS order_number,
        MAX(orders.order_purchase_timestamp) OVER () AS data_end
    FROM orders
    JOIN customers
        ON orders.customer_id = customers.customer_id
    WHERE
        orders.order_status = 'delivered' AND
        orders.order_delivered_customer_date IS NOT NULL
    WINDOW customer_history AS (
        PARTITION BY customers.customer_unique_id
        ORDER BY orders.order_purchase_timestamp
    )
)

SELECT
    delivery AS first_order_delivery,
    COUNT(*) AS customers_count,
    SUM(
        CASE
            WHEN next_purchased_at <= purchased_at + INTERVAL '90 days'
                THEN 1
            ELSE 0
        END
    ) AS repeat_customers,
    ROUND(
        AVG(
            CASE
                WHEN next_purchased_at <= purchased_at + INTERVAL '90 days'
                    THEN 1
                ELSE 0
            END
        ), 4
    ) AS repeat_share
FROM customer_orders
WHERE
    order_number = 1 AND
    purchased_at <= data_end - INTERVAL '90 days'
GROUP BY delivery;