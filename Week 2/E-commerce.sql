-- Unique Orders --

SELECT COUNT(DISTINCT order_id) AS Total_Unique_Orders
FROM order_items_clean;

-- Total Revenue --

SELECT SUM(price_usd) AS Total_Revenue
FROM order_items_clean;

-- Products with highest revenue --

SELECT p.product_name, SUM(oi.price_usd) AS Total_Revenue 
FROM order_items_clean oi
JOIN products_clean p
ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_revenue DESC;

-- Marketing Source that generated Most --

SELECT utm_source, COUNT(DISTINCT website_session_id) AS Session
FROM website_sessions_clean 
GROUP BY utm_source
ORDER BY Session DESC;


-- Device type that generated Most --

SELECT device_type, COUNT(DISTINCT website_session_id) AS Session
FROM website_sessions_clean 
GROUP BY device_type
ORDER BY Session DESC;


-- Order conversion rate --

SELECT COUNT(DISTINCT ws.website_session_id) AS Sessions,
COUNT(DISTINCT om.order_id) AS Orders,
COUNT(DISTINCT om.order_id) * 100 / COUNT(DISTINCT ws.website_session_id) AS Conversion_rate
FROM website_sessions_clean ws
LEFT JOIN orders_mav_clean om
ON ws.website_session_id = om.website_session_id;


-- Total Refund --

SELECT COUNT(DISTINCT order_item_refund_id) AS Order_Refunded,
SUM(refund_amount_usd) AS Total_Refund_usd
FROM order_item_refund_clean;


-- Highest to Lowest Revenue by Month --

SELECT MONTHNAME(date_created_at) AS Month,
SUM(price_usd) AS Revenue
FROM order_items_clean
GROUP BY MONTHNAME(date_created_at)
ORDER BY Revenue DESC;



-- Average Order --

SELECT round(SUM(price_usd) / COUNT(DISTINCT order_id), 2) AS Avg_order
FROM order_items_clean;




