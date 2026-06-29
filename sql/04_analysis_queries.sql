-- ===========================================
-- 1. Total Revenue
-- ===========================================
-- Business Insight:
-- Calculates the total revenue generated from all products sold.
--
-- Business Use Case:
-- Helps management monitor overall business performance and sales growth.
--
-- KPI:
-- Total Revenue
-- ===========================================

SELECT ROUND(SUM(price),2) AS total_revenue
FROM order_items;

-- ===========================================
-- 2. Total Orders
-- ===========================================
-- Business Insight:
-- Counts the total number of unique customer orders placed.
--
-- Business Use Case:
-- Measures overall customer activity and business demand.
--
-- KPI:
-- Total Orders
-- ===========================================

SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM orders;

-- ===========================================
-- 3. Average Order Value (AOV)
-- ===========================================
-- Business Insight:
-- Calculates the average revenue generated from each customer order.
--
-- Business Use Case:
-- Evaluates customer purchasing behavior and pricing effectiveness.
--
-- KPI:
-- Average Order Value (AOV)
-- ===========================================

SELECT
    ROUND(
        SUM(price) /
        COUNT(DISTINCT order_id),
        2
    ) AS average_order_value
FROM order_items;

-- ===========================================
-- 4. Monthly Revenue Trend
-- ===========================================
-- Business Insight:
-- Analyzes monthly revenue trends to identify business growth and seasonality.
--
-- Business Use Case:
-- Supports forecasting and strategic sales planning.
--
-- KPI:
-- Monthly Revenue
-- ===========================================

SELECT
    DATE_TRUNC('month', o.order_purchase_timestamp) AS month,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    DATE_TRUNC('month', o.order_purchase_timestamp)
ORDER BY
    month;

-- ===========================================
-- 5. Monthly Orders Trend
-- ===========================================
-- Business Insight:
-- Tracks monthly customer order volume over time.
--
-- Business Use Case:
-- Helps identify seasonal demand patterns and customer purchasing trends.
--
-- KPI:
-- Monthly Orders
-- ===========================================
SELECT
    DATE_TRUNC('month', order_purchase_timestamp) AS month,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY
    DATE_TRUNC('month', order_purchase_timestamp)
ORDER BY
    month;

-- ===========================================
-- 6. Top 10 Product Categories by Revenue
-- ===========================================
-- Business Insight:
-- Identifies product categories generating the highest revenue.
--
-- Business Use Case:
-- Supports inventory planning and product portfolio optimization.
--
-- KPI:
-- Revenue by Product Category
-- ===========================================

SELECT
    p.product_category_name,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY
    p.product_category_name
ORDER BY
    total_revenue DESC
LIMIT 10;

-- ===========================================
-- 7. Top 10 Sellers by Revenue
-- ===========================================
-- Business Insight:
-- Identifies the highest-performing sellers based on sales revenue.
--
-- Business Use Case:
-- Helps evaluate seller performance and improve marketplace management.
--
-- KPI:
-- Seller Revenue
-- ===========================================

SELECT
    s.seller_id,
    s.seller_city,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM order_items oi
JOIN sellers s
    ON oi.seller_id = s.seller_id
GROUP BY
    s.seller_id,
    s.seller_city
ORDER BY
    total_revenue DESC
LIMIT 10;

-- ===========================================
-- 8. State-wise Revenue
-- ===========================================
-- Business Insight:
-- Compares total revenue generated across different customer states.
--
-- Business Use Case:
-- Identifies high-performing geographical markets.
--
-- KPI:
-- Revenue by State
-- ===========================================

SELECT
    c.customer_state,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    c.customer_state
ORDER BY
    total_revenue DESC;

-- ===========================================
-- 9. Payment Type Analysis
-- ===========================================
-- Business Insight:
-- Analyzes customer payment preferences and payment value.
--
-- Business Use Case:
-- Helps optimize payment options and improve customer experience.
--
-- KPI:
-- Payment Distribution
-- ===========================================

SELECT
    payment_type,
    COUNT(*) AS total_transactions,
    ROUND(SUM(payment_value), 2) AS total_payment
FROM payments
GROUP BY
    payment_type
ORDER BY
    total_payment DESC;

-- ===========================================
-- 10. Average Delivery Time (Days)
-- ===========================================
-- Business Insight:
-- Calculates the average delivery duration for customer orders.
--
-- Business Use Case:
-- Monitors logistics performance and delivery efficiency.
--
-- KPI:
-- Average Delivery Days
-- ===========================================

SELECT
    ROUND(
        AVG(
            EXTRACT(
                EPOCH FROM (
                    order_delivered_customer_date -
                    order_purchase_timestamp
                )
            ) / 86400
        ),
        2
    ) AS avg_delivery_days
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;

-- ===========================================
-- 11. Top 10 Customers by Spending
-- ===========================================
-- Business Insight:
-- Identifies customers contributing the highest revenue.
--
-- Business Use Case:
-- Supports customer segmentation and loyalty program planning.
--
-- KPI:
-- Customer Lifetime Spend
-- ===========================================

SELECT
    c.customer_unique_id,
    ROUND(SUM(oi.price), 2) AS total_spent
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    c.customer_unique_id
ORDER BY
    total_spent DESC
LIMIT 10;

-- ===========================================
-- 12. Order Status Distribution
-- ===========================================
-- Business Insight:
-- Displays the distribution of orders across different processing stages.
--
-- Business Use Case:
-- Helps monitor order fulfillment performance.
--
-- KPI:
-- Order Status Distribution
-- ===========================================

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY
    order_status
ORDER BY
    total_orders DESC;

-- ===========================================
-- 13. Average Items Per Order
-- ===========================================
-- Business Insight:
-- Calculates the average number of products purchased in each order.
--
-- Business Use Case:
-- Measures customer basket size and purchasing behavior.
--
-- KPI:
-- Average Basket Size
-- ===========================================

SELECT
    ROUND(
        AVG(item_count),
        2
    ) AS avg_items_per_order
FROM
(
    SELECT
        order_id,
        COUNT(order_item_id) AS item_count
    FROM order_items
    GROUP BY order_id
) AS order_summary;

-- ===========================================
-- 14. Revenue by Seller State
-- ===========================================
-- Business Insight:
-- Compares seller revenue across different states.
--
-- Business Use Case:
-- Identifies top-performing seller regions.
--
-- KPI:
-- Seller State Revenue
-- ===========================================

SELECT
    s.seller_state,
    ROUND(SUM(oi.price),2) AS total_revenue
FROM sellers s
JOIN order_items oi
ON s.seller_id = oi.seller_id
GROUP BY
    s.seller_state
ORDER BY
    total_revenue DESC;

-- ===========================================
-- 15. Payment Method Distribution
-- ===========================================
-- Business Insight:
-- Calculates the percentage share of each payment method.
--
-- Business Use Case:
-- Helps understand customer payment preferences.
--
-- KPI:
-- Payment Method Share
-- ===========================================

SELECT
    payment_type,
    COUNT(*) AS total_transactions,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM payments
GROUP BY payment_type
ORDER BY percentage DESC;

-- ===========================================
-- 16. Top 10 Products by Revenue
-- ===========================================
-- Business Insight:
-- Identifies individual products generating the highest sales revenue.
--
-- Business Use Case:
-- Supports product performance analysis and inventory planning.
--
-- KPI:
-- Product Revenue
-- ===========================================

SELECT
    oi.product_id,
    p.product_category_name,
    ROUND(SUM(oi.price),2) AS total_revenue
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY
    oi.product_id,
    p.product_category_name
ORDER BY
    total_revenue DESC
LIMIT 10;

-- ===========================================
-- 17. Revenue by Order Status
-- ===========================================
-- Business Insight:
-- Measures revenue contribution from each order status.
--
-- Business Use Case:
-- Evaluates revenue impact of delivered, canceled, and other order statuses.
--
-- KPI:
-- Revenue by Order Status
-- ===========================================

SELECT
    o.order_status,
    ROUND(SUM(oi.price),2) AS total_revenue
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY
    o.order_status
ORDER BY
    total_revenue DESC;

-- ===========================================
-- 18. Monthly Payment Trend
-- ===========================================
-- Business Insight:
-- Tracks payment collection trends on a monthly basis.
--
-- Business Use Case:
-- Helps monitor cash flow and payment performance.
--
-- KPI:
-- Monthly Payment Value
-- ===========================================

SELECT
    DATE_TRUNC('month',o.order_purchase_timestamp) AS month,
    ROUND(SUM(p.payment_value),2) AS total_payment
FROM orders o
JOIN payments p
ON o.order_id = p.order_id
GROUP BY
    DATE_TRUNC('month',o.order_purchase_timestamp)
ORDER BY
    month;

-- ===========================================
-- 19. Customer State-wise Orders
-- ===========================================
-- Business Insight:
-- Compares customer order volume across different states.
--
-- Business Use Case:
-- Identifies regions with the highest customer demand.
--
-- KPI:
-- Orders by Customer State
-- ===========================================

SELECT
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY
    c.customer_state
ORDER BY
    total_orders DESC;

-- ===========================================
-- 20. Top 10 Cities by Orders
-- ===========================================
-- Business Insight:
-- Identifies cities with the highest order volume.
--
-- Business Use Case:
-- Supports regional sales strategy and market expansion.
--
-- KPI:
-- Orders by City
-- ===========================================

SELECT
    c.customer_city,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY
    c.customer_city
ORDER BY
    total_orders DESC
LIMIT 10;


/*
====================================================
End of Business Analysis Queries

Total Queries      : 20
Database           : PostgreSQL
Dataset            : Brazilian E-commerce (Olist)
Purpose            : Power BI Dashboard & Business Analytics

Author             : Devraj Prasad
====================================================
*/