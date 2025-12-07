--Calculate delivery time per order
SELECT
	order_id,
	DATEDIFF(DAY, order_purchase_timestamp, order_delivered_customer_date) AS days_to_deliver
FROM v_orders_enriched
WHERE order_delivered_customer_date IS NOT NULL;

--Calculate average delivery time
SELECT
	AVG(DATEDIFF(DAY,order_purchase_timestamp, order_delivered_customer_date)) AS days_to_deliver
FROM v_orders_enriched
WHERE order_delivered_customer_date IS NOT NULL;

-- Create a delivery performance view
CREATE VIEW v_delivery_performance AS
SELECT
	order_id,
	customer_id,
	order_status,
	order_purchase_timestamp,
	order_delivered_customer_date,
	order_estimated_delivery_date,
	DATEDIFF(DAY, order_purchase_timestamp, order_delivered_customer_date) AS days_to_deliver,
	DATEDIFF(DAY, order_purchase_timestamp, order_estimated_delivery_date) AS estimated_delivery_days,
	DATEDIFF(DAY, order_estimated_delivery_date, order_delivered_customer_date) AS delivery_delay
FROM v_orders_enriched
WHERE order_delivered_customer_date IS NOT NULL;

SELECT TOP 20 * FROM v_delivery_performance;

-- Average delay
SELECT AVG(delivery_delay) AS avg_delay
FROM v_delivery_performance;

-- Delivered on time or delay
SELECT
	CASE
		WHEN delivery_delay <= 0 THEN 'On time / Early'
		ELSE 'Late'
	END AS delivery_status,
	COUNT(*) AS num_orders
FROM v_delivery_performance
GROUP BY
	CASE 
		WHEN delivery_delay <= 0 THEN 'On time / Early'
		ELSE 'Late'
	END;

--Delivery performance by state
SELECT
	c.customer_state,
	AVG(dp.delivery_delay) AS avg_state_delay
FROM v_delivery_performance AS dp
JOIN olist_customers AS c
	ON dp.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY avg_state_delay DESC;

-- Delivery time vs review score
SELECT
    CASE 
        WHEN dp.delivery_delay <= 0 THEN 'On time / Early'
        ELSE 'Late'
    END AS delivery_status,
    AVG(oe.avg_review_score) AS avg_review_score,
    COUNT(*) AS num_orders
FROM v_delivery_performance dp
LEFT JOIN v_orders_enriched oe
    ON dp.order_id = oe.order_id
GROUP BY
    CASE 
        WHEN dp.delivery_delay <= 0 THEN 'On time / Early'
        ELSE 'Late'
    END;


        