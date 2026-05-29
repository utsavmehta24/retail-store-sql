USE retail_store;

-- 1. Scalar subquery in SELECT: show each product with the overall average price.
SELECT
    product_id,
    name,
    category,
    price,
    (SELECT ROUND(AVG(price), 2) FROM products) AS overall_average_price
FROM products
ORDER BY price DESC;

-- 2. Subquery in WHERE: products priced above the overall average price.
SELECT
    product_id,
    name,
    category,
    price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
)
ORDER BY price DESC;

-- 3. Subquery in FROM: category-level average product prices.
SELECT
    category_summary.category,
    category_summary.product_count,
    category_summary.average_price
FROM (
    SELECT
        category,
        COUNT(*) AS product_count,
        ROUND(AVG(price), 2) AS average_price
    FROM products
    GROUP BY category
) AS category_summary
ORDER BY category_summary.average_price DESC;

-- 4. EXISTS: customers who have placed at least one order.
SELECT
    customer_id,
    name,
    email
FROM customers AS c
WHERE EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.customer_id = c.customer_id
)
ORDER BY name;

-- 5. NOT EXISTS: customers who have not placed any orders.
SELECT
    customer_id,
    name,
    email
FROM customers AS c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.customer_id = c.customer_id
)
ORDER BY name;

-- 6. Customers with orders using IN.
SELECT
    customer_id,
    name,
    email
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
)
ORDER BY customer_id;

-- 7. Customers without orders using NOT IN.
SELECT
    customer_id,
    name,
    email
FROM customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM orders
)
ORDER BY customer_id;

-- 8. Highest-value order or tied highest-value orders.
SELECT
    order_id,
    customer_id,
    order_date,
    status,
    total_amount
FROM orders
WHERE total_amount = (
    SELECT MAX(total_amount)
    FROM orders
)
ORDER BY order_id;

-- 9. Customers whose order count is above the average customer order count.
SELECT
    customer_order_counts.customer_id,
    customer_order_counts.name,
    customer_order_counts.order_count
FROM (
    SELECT
        c.customer_id,
        c.name,
        COUNT(o.order_id) AS order_count
    FROM customers AS c
    LEFT JOIN orders AS o
        ON o.customer_id = c.customer_id
    GROUP BY c.customer_id, c.name
) AS customer_order_counts
WHERE customer_order_counts.order_count > (
    SELECT AVG(order_totals.order_count)
    FROM (
        SELECT
            c.customer_id,
            COUNT(o.order_id) AS order_count
        FROM customers AS c
        LEFT JOIN orders AS o
            ON o.customer_id = c.customer_id
        GROUP BY c.customer_id
    ) AS order_totals
)
ORDER BY customer_order_counts.order_count DESC, customer_order_counts.name;

-- 10. Review example: products with an average rating above the overall review average.
SELECT
    product_review_summary.product_id,
    product_review_summary.name,
    product_review_summary.review_count,
    product_review_summary.average_rating
FROM (
    SELECT
        p.product_id,
        p.name,
        COUNT(pr.review_id) AS review_count,
        ROUND(AVG(pr.rating), 2) AS average_rating
    FROM products AS p
    INNER JOIN product_reviews AS pr
        ON pr.product_id = p.product_id
    GROUP BY p.product_id, p.name
) AS product_review_summary
WHERE product_review_summary.average_rating > (
    SELECT AVG(rating)
    FROM product_reviews
)
ORDER BY product_review_summary.average_rating DESC, product_review_summary.review_count DESC;

-- 11. Order example: orders that include at least one product above average price.
SELECT
    order_id,
    customer_id,
    order_date,
    status,
    total_amount
FROM orders AS o
WHERE EXISTS (
    SELECT 1
    FROM order_items AS oi
    INNER JOIN products AS p
        ON p.product_id = oi.product_id
    WHERE oi.order_id = o.order_id
      AND p.price > (
          SELECT AVG(price)
          FROM products
      )
)
ORDER BY order_date DESC;
