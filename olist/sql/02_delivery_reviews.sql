SELECT
    CASE
        WHEN 
			CAST(orders.order_delivered_customer_date AS DATE) > CAST(orders.order_estimated_delivery_date AS DATE)
        THEN 'late'
        ELSE 'on_time'
    END AS delivery,
	COUNT(*) AS reviews_count,
	ROUND((AVG(reviews.review_score)), 2) AS avg_review_score,
	ROUND(
		(
			AVG(
				CASE
					WHEN reviews.review_score < 3
					THEN 1
					ELSE 0
				END
			)
		), 2
	) AS bad_share
FROM orders
JOIN order_reviews AS reviews
ON orders.order_id = reviews.order_id
WHERE 
	orders.order_status = 'delivered' AND
	orders.order_delivered_customer_date IS NOT NULL
GROUP BY delivery