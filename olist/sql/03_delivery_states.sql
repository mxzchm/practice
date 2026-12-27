SELECT 
	customers.customer_state AS state,
	COUNT(*) AS total_orders,
	ROUND(
		AVG(
			CASE
				WHEN 
					CAST(orders.order_delivered_customer_date AS DATE) > CAST(orders.order_estimated_delivery_date AS DATE)
				THEN 1
				ELSE 0
			END
		), 4
	) AS late_share
FROM customers
JOIN orders
ON customers.customer_id = orders.customer_id
WHERE 
	orders.order_status = 'delivered' AND
	orders.order_delivered_customer_date IS NOT NULL
GROUP BY customers.customer_state
ORDER BY late_share DESC