-- Orders Places
SELECT COUNT(*) AS orders_placed
FROM olist_orders;

-- Payment Confirmed
SELECT COUNT(DISTINCT order_id) AS orders_paid
FROM olist_order_payments;

-- Delivered
SELECT COUNT(*) AS orders_delivered
FROM olist_orders
WHERE order_delivered_customer_date IS NOT NULL;

-- Review submitted
SELECT COUNT(DISTINCT order_id) AS order_reviewed
FROM olist_order_reviews;

-- Create funnel
CREATE VIEW v_funnel AS
SELECT
	(SELECT COUNT(*) FROM olist_orders) AS orders_placed,
	(SELECT COUNT(DISTINCT order_id) FROM olist_order_payments) AS orders_paid,
	(SELECT COUNT(*) FROM olist_orders WHERE order_delivered_customer_date IS NOT NULL) AS orders_delivered,
	(SELECT COUNT(DISTINCT order_id) FROM olist_order_reviews) AS orders_reviewed;

SELECT * FROM v_funnel;

-- Create more advanced funnel
SELECT COUNT(*) AS orders_approved
FROM olist_orders
WHERE order_approved_at IS NOT NULL;

SELECT COUNT(*) orders_shipped
FROM olist_orders
WHERE order_delivered_carrier_date IS NOT NULL;

SELECT COUNT(DISTINCT order_id) AS positive_reviews
FROM olist_order_reviews
WHERE review_score >= 4;

-- Repeat purchase customers
SELECT COUNT(*) AS repeat_customers
FROM (
	SELECT customer_unique_id
	FROM olist_customers c
	JOIN olist_orders o
	ON c.customer_id = o.customer_id
	GROUP BY  customer_unique_id
	HAVING COUNT(order_id) >= 2
	) AS t;

CREATE VIEW v_funnel_advanced AS
SELECT
	(SELECT COUNT(*) FROM olist_orders) AS orders_placed,
	(SELECT COUNT(*) FROM olist_orders WHERE order_approved_at IS NOT NULL) AS orders_approved,
	(SELECT COUNT(*) FROM olist_orders WHERE order_delivered_carrier_date IS NOT NULL) AS orders_shipped,
	(SELECT COUNT(*) FROM olist_orders WHERE order_delivered_customer_date IS NOT NULL) AS orders_delivered,
	(SELECT COUNT(DISTINCT order_id) FROM olist_order_reviews) AS orders_reviewed,
	(SELECT COUNT(DISTINCT order_id) FROM olist_order_reviews WHERE review_score >=4 ) AS positive_reviews,
	(SELECT COUNT(*) FROM (
		SELECT customer_unique_id
		FROM olist_customers c
		JOIN olist_orders o
			ON c.customer_id = o.customer_id
		GROUP BY customer_unique_id
		HAVING COUNT(order_id) >=2
		) AS t) AS repeat_customers;

SELECT * FROM v_funnel_advanced;

-- Calculate conversion rates
SELECT 
	orders_placed,
	orders_approved,
	CAST(orders_approved AS FLOAT) / orders_placed AS approval_rate,

	orders_shipped,
	CAST(orders_shipped AS FLOAT) / orders_approved AS ship_rate,
	
	orders_delivered,
	CAST(orders_delivered AS FLOAT) / orders_shipped AS deliver_rate,

	orders_reviewed,
	CAST(orders_reviewed AS FLOAT) / orders_delivered AS review_rate,

	positive_reviews,
	CAST(positive_reviews AS FLOAT) / orders_reviewed AS positive_review_rate,

	repeat_customers,
	CAST(repeat_customers AS FLOAT) / orders_placed AS repeat_customer_rate
FROM v_funnel_advanced;


