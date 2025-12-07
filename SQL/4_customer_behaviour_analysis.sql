/*
This phase gives insights like:

	Which customers buy more?
	Which regions perform best?
	Who are repeat customers?
	What is their lifetime value (LTV)?
	Are there behavioural patterns?
	What states or cities are high value?
*/

-- Create customer summary 
CREATE VIEW v_customer_summary AS
SELECT
    c.customer_unique_id,
    COUNT(o.order_id) AS total_orders,
    SUM(i.order_value) AS total_spent,
    MIN(o.order_purchase_timestamp) AS first_purchase_date,
    MAX(o.order_purchase_timestamp) AS last_purchase_date
FROM olist_customers c
LEFT JOIN olist_orders o
    ON c.customer_id = o.customer_id
LEFT JOIN v_order_items i
    ON o.order_id = i.order_id
GROUP BY 
    c.customer_unique_id;

SELECT TOP 20 * FROM v_customer_summary;

-- New and returning customers
SELECT 
	CASE
		WHEN total_orders = 1 THEN 'New'
		ELSE 'Returning'
	END AS customer_type,
	COUNT(*) AS num_customers
FROM v_customer_summary
GROUP BY 
	CASE
		WHEN total_orders = 1 THEN 'New'
		ELSE 'Returning'
	END;

-- Value segmentation
SELECT
	CASE
		WHEN total_spent < 100 THEN 'Low Value (<100)'
		WHEN total_spent BETWEEN 100 AND 300 THEN 'Mid Value (100-300)'
		WHEN total_spent BETWEEN 300 AND 600 THEN 'High Value (300-600)'
		ELSE 'VIP (>600)'
	END AS customer_segment,
	COUNT(*) AS num_customers,
	AVG(total_spent) AS avg_spending
FROM v_customer_summary
GROUP BY 
	CASE
		WHEN total_spent < 100 THEN 'Low Value (<100)'
		WHEN total_spent BETWEEN 100 AND 300 THEN 'Mid Value (100-300)'
		WHEN total_spent BETWEEN 300 AND 600 THEN 'High Value (300-600)'
		ELSE 'VIP (>600)'
	END
ORDER BY avg_spending;

-- Geography analysis
SELECT
	c.customer_state,
	COUNT(v.customer_unique_id) AS num_customers,
	AVG(v.total_spent) AS avg_customer_value
FROM v_customer_summary v
JOIN olist_customers c
	ON v.customer_unique_id = c.customer_unique_id
GROUP BY c.customer_state
ORDER BY avg_customer_value DESC;

-- Loyalty Insights
SELECT 
	customer_unique_id,
	DATEDIFF(
		DAY,
		MIN(first_purchase_date),
		MAX(last_purchase_date)) AS days_between_first_last,
	MAX(total_orders) AS total_orders
FROM v_customer_summary
WHERE total_orders >= 2
GROUP BY customer_unique_id
ORDER BY days_between_first_last DESC;
