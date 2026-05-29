USE retail_store;

-- Level 03: Aggregations
-- Retail aggregation queries using COUNT, SUM, AVG, MIN, MAX, GROUP BY, and HAVING.

-- 1. Overall order totals and revenue.
SELECT
    COUNT(*) AS total_orders,
    SUM(total_amount) AS total_order_value,
    AVG(total_amount) AS average_order_value,
    MIN(total_amount) AS smallest_order_value,
    MAX(total_amount) AS largest_order_value
FROM orders;

-- 2. Order count and revenue by order status.
SELECT
    status,
    COUNT(*) AS order_count,
    SUM(total_amount) AS total_revenue,
    AVG(total_amount) AS average_order_value
FROM orders
GROUP BY status
ORDER BY order_count DESC, total_revenue DESC;

-- 3. Monthly order count and revenue.
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS order_month,
    COUNT(*) AS order_count,
    SUM(total_amount) AS total_revenue,
    AVG(total_amount) AS average_order_value
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY order_month;

-- 4. Customer order summary.
SELECT
    c.customer_id,
    c.name AS customer_name,
    COUNT(o.order_id) AS order_count,
    COALESCE(SUM(o.total_amount), 0) AS total_spent,
    COALESCE(AVG(o.total_amount), 0) AS average_order_value,
    MIN(o.order_date) AS first_order_date,
    MAX(o.order_date) AS latest_order_date
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC, order_count DESC;

-- 5. Customers with more than five orders.
SELECT
    c.customer_id,
    c.name AS customer_name,
    COUNT(o.order_id) AS order_count,
    SUM(o.total_amount) AS total_spent
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
HAVING COUNT(o.order_id) > 5
ORDER BY order_count DESC, total_spent DESC;

-- 6. Product category inventory and price summary.
SELECT
    category,
    COUNT(*) AS product_count,
    SUM(stock_quantity) AS total_stock_units,
    AVG(price) AS average_price,
    MIN(price) AS lowest_price,
    MAX(price) AS highest_price
FROM products
GROUP BY category
ORDER BY product_count DESC, category;

-- 7. Product category sales summary from order items.
SELECT
    p.category,
    COUNT(DISTINCT oi.order_id) AS order_count,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.item_price) AS item_revenue,
    AVG(oi.item_price) AS average_item_price
FROM order_items AS oi
INNER JOIN products AS p
    ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY item_revenue DESC;

-- 8. Top products by units sold and revenue.
SELECT
    p.product_id,
    p.name AS product_name,
    p.category,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.item_price) AS item_revenue,
    COUNT(DISTINCT oi.order_id) AS order_count
FROM products AS p
INNER JOIN order_items AS oi
    ON p.product_id = oi.product_id
GROUP BY p.product_id, p.name, p.category
ORDER BY item_revenue DESC, units_sold DESC
LIMIT 10;

-- 9. Payment method summary.
SELECT
    method,
    COUNT(*) AS payment_count,
    SUM(amount_paid) AS total_paid,
    AVG(amount_paid) AS average_payment,
    MIN(amount_paid) AS smallest_payment,
    MAX(amount_paid) AS largest_payment
FROM payments
GROUP BY method
ORDER BY total_paid DESC;

-- 10. Monthly payment summary.
SELECT
    DATE_FORMAT(payment_date, '%Y-%m') AS payment_month,
    COUNT(*) AS payment_count,
    SUM(amount_paid) AS total_paid,
    AVG(amount_paid) AS average_payment
FROM payments
GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
ORDER BY payment_month;

-- 11. Order item quantity summary by order.
SELECT
    o.order_id,
    o.status,
    COUNT(oi.order_item_id) AS line_item_count,
    SUM(oi.quantity) AS total_units,
    SUM(oi.quantity * oi.item_price) AS calculated_order_value,
    o.total_amount AS recorded_order_value
FROM orders AS o
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
GROUP BY o.order_id, o.status, o.total_amount
ORDER BY calculated_order_value DESC;

-- 12. Categories with strong sales volume.
SELECT
    p.category,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.item_price) AS item_revenue
FROM order_items AS oi
INNER JOIN products AS p
    ON oi.product_id = p.product_id
GROUP BY p.category
HAVING SUM(oi.quantity) >= 100
ORDER BY units_sold DESC;

-- 13. Product review summary by category.
SELECT
    p.category,
    COUNT(pr.review_id) AS review_count,
    AVG(pr.rating) AS average_rating,
    MIN(pr.rating) AS lowest_rating,
    MAX(pr.rating) AS highest_rating
FROM products AS p
LEFT JOIN product_reviews AS pr
    ON p.product_id = pr.product_id
GROUP BY p.category
ORDER BY average_rating DESC, review_count DESC;

-- 14. Products with at least three reviews.
SELECT
    p.product_id,
    p.name AS product_name,
    p.category,
    COUNT(pr.review_id) AS review_count,
    AVG(pr.rating) AS average_rating
FROM products AS p
INNER JOIN product_reviews AS pr
    ON p.product_id = pr.product_id
GROUP BY p.product_id, p.name, p.category
HAVING COUNT(pr.review_id) >= 3
ORDER BY average_rating DESC, review_count DESC;

-- 15. Customer payment summary through orders.
SELECT
    c.customer_id,
    c.name AS customer_name,
    COUNT(DISTINCT o.order_id) AS paid_order_count,
    COUNT(p.payment_id) AS payment_count,
    SUM(p.amount_paid) AS total_paid,
    AVG(p.amount_paid) AS average_payment
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
INNER JOIN payments AS p
    ON o.order_id = p.order_id
GROUP BY c.customer_id, c.name
ORDER BY total_paid DESC, paid_order_count DESC;