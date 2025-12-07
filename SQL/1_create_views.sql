-- Verify the tables are correctly imported
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.tables;

-- Create view for items + value per order
CREATE VIEW v_order_items AS
SELECT
	order_id,
	COUNT(*) AS num_items,
	SUM(price + freight_value) AS order_value
FROM olist_order_items
GROUP BY order_id;

SELECT TOP 5 * FROM v_order_items;

-- Create view for total payment per order
CREATE VIEW v_order_payments AS
SELECT
	order_id,
	SUM(payment_value) AS total_payment,
	COUNT(*) AS num_payments
FROM olist_order_payments
GROUP BY order_id;

SELECT TOP 5 * FROM v_order_payments;

-- Create view for average review per order
CREATE VIEW v_order_reviews AS
SELECT
	order_id,
	AVG(review_score * 1.0) AS avg_review_score
FROM olist_order_reviews
GROUP BY order_id;

SELECT TOP 5 * FROM v_order_reviews;

-- Create view for main analysis table
CREATE VIEW v_orders_enriched AS
SELECT
	o.order_id,
	o.customer_id,
	o.order_status,
	o.order_purchase_timestamp,
	o.order_approved_at,
	o.order_delivered_carrier_date,
	o.order_delivered_customer_date,
	o.order_estimated_delivery_date,
	i.num_items,
	i.order_value,
	p.total_payment,
	p.num_payments,
	r.avg_review_score
FROM olist_orders AS o
LEFT JOIN v_order_items AS i
	on o.order_id = i.order_id
LEFT JOIN v_order_payments AS p
	on o.order_id = p.order_id
LEFT JOIN v_order_reviews AS r
	on o.order_id = r.order_id;

SELECT TOP 10 * FROM v_orders_enriched;

--Check all views exist
SELECT name
FROM sys.views;

