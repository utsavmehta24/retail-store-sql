USE retail_store;

-- 1. INNER JOIN: list orders with customer details.
SELECT
    o.order_id,
    o.order_date,
    o.status AS order_status,
    o.total_amount,
    c.customer_id,
    c.name AS customer_name,
    c.email AS customer_email,
    c.phone AS customer_phone
FROM orders AS o
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id
ORDER BY o.order_date DESC, o.order_id;

-- 2. LEFT JOIN: show all customers and any orders they placed.
SELECT
    c.customer_id,
    c.name AS customer_name,
    c.email AS customer_email,
    o.order_id,
    o.order_date,
    o.status AS order_status,
    o.total_amount
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
ORDER BY c.name, o.order_date DESC;

-- 3. RIGHT JOIN: show all orders with matching customer details.
SELECT
    c.customer_id,
    c.name AS customer_name,
    o.order_id,
    o.order_date,
    o.status AS order_status,
    o.total_amount
FROM customers AS c
RIGHT JOIN orders AS o
    ON c.customer_id = o.customer_id
ORDER BY o.order_date DESC, o.order_id;

-- 4. Three-table join: customer order summary with payment details.
SELECT
    c.customer_id,
    c.name AS customer_name,
    o.order_id,
    o.order_date,
    o.status AS order_status,
    o.total_amount,
    p.payment_id,
    p.payment_date,
    p.amount_paid,
    p.method AS payment_method
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
LEFT JOIN payments AS p
    ON o.order_id = p.order_id
ORDER BY o.order_date DESC, o.order_id, p.payment_id;

-- 5. Three-table join: sold products with order and customer details.
SELECT
    p.product_id,
    p.name AS product_name,
    p.category,
    oi.quantity,
    oi.item_price AS unit_price,
    oi.quantity * oi.item_price AS line_total,
    o.order_id,
    o.order_date,
    c.name AS customer_name
FROM order_items AS oi
INNER JOIN products AS p
    ON oi.product_id = p.product_id
INNER JOIN orders AS o
    ON oi.order_id = o.order_id
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id
ORDER BY o.order_date DESC, o.order_id, p.name;

-- 6. Customer, order, item, product, and payment details in one report.
SELECT
    c.customer_id,
    c.name AS customer_name,
    o.order_id,
    o.status AS order_status,
    pr.product_id,
    pr.name AS product_name,
    oi.quantity,
    oi.item_price AS unit_price,
    oi.quantity * oi.item_price AS line_total,
    pay.payment_id,
    pay.amount_paid,
    pay.method AS payment_method
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
INNER JOIN products AS pr
    ON oi.product_id = pr.product_id
LEFT JOIN payments AS pay
    ON o.order_id = pay.order_id
ORDER BY c.name, o.order_id, pr.name;

-- 7. Product sales totals from sold order items.
SELECT
    p.product_id,
    p.name AS product_name,
    p.category,
    SUM(oi.quantity) AS total_units_sold,
    SUM(oi.quantity * oi.item_price) AS total_sales_amount
FROM products AS p
INNER JOIN order_items AS oi
    ON p.product_id = oi.product_id
GROUP BY
    p.product_id,
    p.name,
    p.category
ORDER BY total_sales_amount DESC, total_units_sold DESC;

-- 8. Customers with no orders.
SELECT
    c.customer_id,
    c.name AS customer_name,
    c.email AS customer_email,
    c.phone AS customer_phone
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL
ORDER BY c.name;

-- 9. Products that have never been sold.
SELECT
    p.product_id,
    p.name AS product_name,
    p.category,
    p.price,
    p.stock_quantity
FROM products AS p
LEFT JOIN order_items AS oi
    ON p.product_id = oi.product_id
WHERE oi.order_item_id IS NULL
ORDER BY p.category, p.name;

-- 10. Orders without payment records.
SELECT
    o.order_id,
    o.order_date,
    o.status AS order_status,
    o.total_amount,
    c.name AS customer_name
FROM orders AS o
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id
LEFT JOIN payments AS p
    ON o.order_id = p.order_id
WHERE p.payment_id IS NULL
ORDER BY o.order_date DESC, o.order_id;

-- 11. Orders without product line items.
SELECT
    o.order_id,
    o.order_date,
    o.status AS order_status,
    o.total_amount,
    c.name AS customer_name
FROM orders AS o
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id
LEFT JOIN order_items AS oi
    ON o.order_id = oi.order_id
WHERE oi.order_item_id IS NULL
ORDER BY o.order_date DESC, o.order_id;

-- 12. Product reviews with customer and product names.
SELECT
    r.review_id,
    p.product_id,
    p.name AS product_name,
    c.customer_id,
    c.name AS customer_name,
    r.rating,
    r.review_text,
    r.review_date
FROM product_reviews AS r
INNER JOIN products AS p
    ON r.product_id = p.product_id
INNER JOIN customers AS c
    ON r.customer_id = c.customer_id
ORDER BY r.review_date DESC, r.review_id;
