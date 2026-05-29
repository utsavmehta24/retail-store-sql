USE retail_store;

-- 1. Select specific customer columns.
SELECT
    customer_id,
    name,
    email
FROM customers;

-- 2. Select all customer records.
SELECT *
FROM customers;

-- 3. Select all product records.
SELECT *
FROM products;

-- 4. Select all order records.
SELECT *
FROM orders;

-- 5. Select all order item records.
SELECT *
FROM order_items;

-- 6. Select all payment records.
SELECT *
FROM payments;

-- 7. Select all product review records.
SELECT *
FROM product_reviews;

-- 8. List each product category once.
SELECT DISTINCT category
FROM products
ORDER BY category;

-- 9. Filter products by one category.
SELECT
    product_id,
    name,
    category,
    price,
    stock_quantity
FROM products
WHERE category = 'Electronics';

-- 10. Filter products by price using comparison operators.
SELECT
    product_id,
    name,
    category,
    price
FROM products
WHERE price > 1000
ORDER BY price DESC;

-- 11. Filter products within a price range.
SELECT
    product_id,
    name,
    category,
    price
FROM products
WHERE price BETWEEN 2000 AND 5000
ORDER BY price ASC;

-- 12. Filter orders by status.
SELECT
    order_id,
    customer_id,
    order_date,
    status,
    total_amount
FROM orders
WHERE status = 'Pending';

-- 13. Filter payments by date.
SELECT
    payment_id,
    order_id,
    payment_date,
    amount_paid,
    method
FROM payments
WHERE payment_date >= '2024-01-01'
ORDER BY payment_date;

-- 14. Use logical operators to find low-stock electronics products.
SELECT
    product_id,
    name,
    category,
    price,
    stock_quantity
FROM products
WHERE category = 'Electronics'
  AND stock_quantity < 10
ORDER BY stock_quantity ASC, name ASC;

-- 15. Use logical operators to find high-value pending or completed orders.
SELECT
    order_id,
    customer_id,
    order_date,
    status,
    total_amount
FROM orders
WHERE total_amount >= 5000
  AND status IN ('Pending', 'Completed')
ORDER BY total_amount DESC;

-- 16. Sort products by price from highest to lowest.
SELECT
    product_id,
    name,
    category,
    price
FROM products
ORDER BY price DESC, name ASC;

-- 17. Show the five most recent orders.
SELECT
    order_id,
    customer_id,
    order_date,
    status,
    total_amount
FROM orders
ORDER BY order_date DESC
LIMIT 5;

-- 18. Show the top five highest-priced products.
SELECT
    product_id,
    name,
    category,
    price
FROM products
ORDER BY price DESC
LIMIT 5;
