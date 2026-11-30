----------------------------------
-- 2. DATA QUALITY VERIFICATION --
----------------------------------

-- 1. Primary Key Verification

SELECT
	COUNT(*) AS total_rows
	, COUNT(DISTINCT oi.order_item_id) AS unique_order_items_id
FROM order_items oi;

SELECT 
	COUNT(*) AS total_rows
	, COUNT(DISTINCT r.order_item_refund_id) AS unique_oir_id
FROM order_item_refunds r;

SELECT 
	COUNT(*) AS total_rows
	, COUNT(DISTINCT o.order_id) AS unique_orders_id
FROM orders o;

SELECT
	COUNT(*) AS total_rows
	, COUNT(DISTINCT p.product_id) AS unique_product_id
FROM products p;

SELECT 
	COUNT(*) AS total_rows
	, COUNT(DISTINCT wp.website_pageview_id) AS unique_wp_id
FROM website_pageviews wp ;

SELECT 
	COUNT(*) AS total_rows
	, COUNT(DISTINCT ws.website_session_id) AS unique_ws_id
FROM website_sessions ws;


-- 2. Foreign Key Verification

SELECT oi.product_id 
FROM order_items oi 
LEFT JOIN products p 
	ON oi.product_id = p.product_id 
WHERE p.product_id IS NULL;

SELECT r.order_item_id 
FROM order_item_refunds r 
LEFT JOIN order_items oi 
	ON r.order_item_id = oi.order_item_id 
WHERE oi.order_item_id IS NULL;

SELECT oi.order_id 
FROM order_items oi 
LEFT JOIN orders o 
	ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;

SELECT r.order_id 
FROM order_item_refunds r 
LEFT JOIN orders o 
	ON r.order_id = o.order_id
WHERE o.order_id IS NULL;

SELECT o.website_session_id 
FROM orders o 
LEFT JOIN website_sessions ws 
	ON o.website_session_id = ws.website_session_id
WHERE ws.website_session_id IS NULL;

SELECT wp.website_session_id 
FROM website_pageviews wp 
LEFT JOIN website_sessions ws 
	ON wp.website_session_id = ws.website_session_id
WHERE ws.website_session_id IS NULL;

 -- 3. Data Validity Checks

SELECT *
FROM order_item_refunds r 
WHERE r.refund_amount_usd < 0;

SELECT *
FROM order_items oi 
WHERE  oi.price_usd <= 0
	OR oi.cogs_usd <= 0;

SELECT *
FROM orders o 
WHERE o.price_usd <= 0
	OR o.cogs_usd <= 0;

SELECT *
FROM orders o 
WHERE o.items_purchased <= 0;

SELECT DISTINCT oi.is_primary_item 
from order_items oi;

SELECT DISTINCT ws.is_repeat_session 
FROM website_sessions ws;

SELECT *
FROM order_item_refunds r  
WHERE r.created_at > current_timestamp;

SELECT *
FROM order_items oi 
WHERE oi.created_at > current_timestamp;

SELECT *
FROM orders o 
WHERE o.created_at > current_timestamp;

SELECT 
	oi.order_item_id 
	, oi.order_id 
	, oi.created_at AS item_created_at
FROM order_items oi 
JOIN orders o 
	ON oi.order_id = o.order_id 
WHERE oi.created_at < o.created_at;

SELECT
	r.order_item_refund_id
	, r.order_id 
	, r.created_at
	, o.created_at 
FROM order_item_refunds r 
JOIN orders o 
	ON r.order_id = o.order_id 
WHERE r.created_at < o.created_at;

SELECT 
	wp.website_session_id 
	, wp.website_pageview_id 
	, wp.created_at 
	, ws.created_at 
FROM website_pageviews wp 
JOIN website_sessions ws 
	ON wp.website_session_id = ws.website_session_id
WHERE wp.created_at < ws.created_at;

-- 4. NULL Value Checks

SELECT *
FROM order_item_refunds r
WHERE r.order_item_refund_id IS NULL 
	OR r.created_at IS NULL 
	OR r.order_item_id IS NULL 
	OR r.order_id IS NULL 
	OR r.refund_amount_usd IS NULL;

SELECT *
FROM order_items oi
WHERE oi.order_item_id IS NULL 
	OR oi.created_at IS NULL
	OR oi.order_id IS NULL 
	OR oi.product_id IS NULL
	OR oi.is_primary_item IS NULL
	OR oi.price_usd IS NULL 
	OR oi.cogs_usd IS NULL;

SELECT *
FROM orders o 
WHERE o.order_id IS NULL 
	OR o.created_at IS NULL 
	OR o.website_session_id IS NULL 
	OR o.user_id IS NULL 
	OR o.primary_product_id IS NULL 
	OR o.items_purchased IS NULL 
	OR o.price_usd IS NULL 
	OR o.cogs_usd IS NULL; 

SELECT *
FROM products p 
WHERE p.product_id IS NULL
	OR p.created_at IS NULL 
	OR p.product_name IS NULL;

SELECT *
FROM website_pageviews wp 
WHERE wp.website_pageview_id IS NULL
	OR wp.created_at IS NULL 
	OR wp.website_session_id IS NULL 
	OR wp.pageview_url IS NULL;

SELECT *
FROM website_sessions ws 
WHERE ws.website_session_id IS NULL 
	OR ws.created_at IS NULL
	OR ws.user_id IS NULL
	OR ws.is_repeat_session IS NULL
	OR ws.utm_source IS NULL 
	OR ws.utm_campaign IS NULL 
	OR ws.utm_content IS NULL
	OR ws.device_type IS NULL
	OR ws.http_referer IS NULL; 
