USE retail_store;

-- 1. Combined customer activity feed: customers who placed orders or wrote reviews.
SELECT
    c.customer_id,
    c.name,
    c.email,
    'Placed Order' AS activity_type
FROM customers AS c
WHERE EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.customer_id = c.customer_id
)
UNION
SELECT
    c.customer_id,
    c.name,
    c.email,
    'Wrote Review' AS activity_type
FROM customers AS c
WHERE EXISTS (
    SELECT 1
    FROM product_reviews AS pr
    WHERE pr.customer_id = c.customer_id
)
ORDER BY customer_id, activity_type;

-- 2. Customer touchpoint events with duplicates preserved.
SELECT
    o.customer_id,
    o.order_id AS event_id,
    o.order_date AS event_at,
    'Order' AS event_type
FROM orders AS o
UNION ALL
SELECT
    pr.customer_id,
    pr.review_id AS event_id,
    CAST(pr.review_date AS DATETIME) AS event_at,
    'Review' AS event_type
FROM product_reviews AS pr
ORDER BY customer_id, event_at, event_type;

-- 3. Products with either current inventory or review engagement.
SELECT
    p.product_id,
    p.name,
    p.category,
    'In Stock' AS reason
FROM products AS p
WHERE p.stock_quantity > 0
UNION
SELECT
    p.product_id,
    p.name,
    p.category,
    'Reviewed' AS reason
FROM products AS p
WHERE EXISTS (
    SELECT 1
    FROM product_reviews AS pr
    WHERE pr.product_id = p.product_id
)
ORDER BY category, name, reason;

-- 4. Product demand signals with duplicates preserved.
SELECT
    p.product_id,
    p.name,
    'Purchased' AS signal_type,
    oi.order_id AS source_id
FROM products AS p
JOIN order_items AS oi
    ON oi.product_id = p.product_id
UNION ALL
SELECT
    p.product_id,
    p.name,
    'Reviewed' AS signal_type,
    pr.review_id AS source_id
FROM products AS p
JOIN product_reviews AS pr
    ON pr.product_id = p.product_id
ORDER BY product_id, signal_type, source_id;

-- 5. Customers who have both placed at least one order and written at least one review.
-- Note: This is the INTERSECT equivalent (MySQL does not natively support INTERSECT).
SELECT
    c.customer_id,
    c.name,
    c.email
FROM customers AS c
WHERE EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.customer_id = c.customer_id
)
AND EXISTS (
    SELECT 1
    FROM product_reviews AS pr
    WHERE pr.customer_id = c.customer_id
)
ORDER BY c.name;

-- 6. Customers who placed orders but have not written any product reviews.
SELECT
    c.customer_id,
    c.name,
    c.email
FROM customers AS c
WHERE EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.customer_id = c.customer_id
)
AND NOT EXISTS (
    SELECT 1
    FROM product_reviews AS pr
    WHERE pr.customer_id = c.customer_id
)
ORDER BY c.name;

-- 7. Customers who wrote reviews but have not placed any orders.
-- Expected: Customers 2, 4, 9, 10, 21, 27 (based on sample data)
SELECT
    c.customer_id,
    c.name,
    c.email
FROM customers AS c
WHERE EXISTS (
    SELECT 1
    FROM product_reviews AS pr
    WHERE pr.customer_id = c.customer_id
)
AND NOT EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.customer_id = c.customer_id
)
ORDER BY c.name;

-- 8. Products that have both been ordered and reviewed.
SELECT
    p.product_id,
    p.name,
    p.category
FROM products AS p
WHERE EXISTS (
    SELECT 1
    FROM order_items AS oi
    WHERE oi.product_id = p.product_id
)
AND EXISTS (
    SELECT 1
    FROM product_reviews AS pr
    WHERE pr.product_id = p.product_id
)
ORDER BY p.category, p.name;

-- 9. Products that have been ordered but never reviewed.
SELECT
    p.product_id,
    p.name,
    p.category
FROM products AS p
WHERE EXISTS (
    SELECT 1
    FROM order_items AS oi
    WHERE oi.product_id = p.product_id
)
AND NOT EXISTS (
    SELECT 1
    FROM product_reviews AS pr
    WHERE pr.product_id = p.product_id
)
ORDER BY p.category, p.name;

-- 10. Products that have reviews but have never appeared in an order.
-- Note: May return 0 rows if all reviewed products were also ordered
SELECT
    p.product_id,
    p.name,
    p.category
FROM products AS p
WHERE EXISTS (
    SELECT 1
    FROM product_reviews AS pr
    WHERE pr.product_id = p.product_id
)
AND NOT EXISTS (
    SELECT 1
    FROM order_items AS oi
    WHERE oi.product_id = p.product_id
)
ORDER BY p.category, p.name;

-- 11. Categories that show either sales demand or review engagement.
SELECT DISTINCT
    p.category,
    'Ordered Category' AS category_signal
FROM products AS p
JOIN order_items AS oi
    ON oi.product_id = p.product_id
UNION
SELECT DISTINCT
    p.category,
    'Reviewed Category' AS category_signal
FROM products AS p
JOIN product_reviews AS pr
    ON pr.product_id = p.product_id
ORDER BY category, category_signal;

-- 12. Categories with ordered products but no reviewed products.
-- Note: May return 0 rows if all categories with orders also have reviews
SELECT DISTINCT
    ordered_products.category
FROM products AS ordered_products
WHERE EXISTS (
    SELECT 1
    FROM order_items AS oi
    WHERE oi.product_id = ordered_products.product_id
)
AND NOT EXISTS (
    SELECT 1
    FROM products AS reviewed_products
    JOIN product_reviews AS pr
        ON pr.product_id = reviewed_products.product_id
    WHERE reviewed_products.category = ordered_products.category
)
ORDER BY ordered_products.category;
