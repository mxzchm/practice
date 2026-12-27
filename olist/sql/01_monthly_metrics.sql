SELECT
    DATE_TRUNC('month', orders.order_purchase_timestamp) AS month,
    COUNT(DISTINCT orders.order_id) AS orders_count,
    ROUND(SUM(order_items.price)::numeric, 2) AS revenue,
	ROUND((SUM(order_items.price) / COUNT(DISTINCT orders.order_id))::numeric, 2) AS avg_order_value
FROM orders 
JOIN order_items
ON orders.order_id = order_items.order_id
WHERE orders.order_status = 'delivered'
GROUP BY month
ORDER BY month;
