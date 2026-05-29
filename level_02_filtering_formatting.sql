USE retail_store;

-- 1. Find customers whose phone number is missing.
SELECT
    customer_id,
    name AS customer_name,
    email AS email_address,
    phone AS phone_number
FROM customers
WHERE phone IS NULL;

-- 2. Find customers whose phone number is available.
SELECT
    customer_id,
    name AS customer_name,
    email AS email_address,
    phone AS phone_number
FROM customers
WHERE phone IS NOT NULL
ORDER BY name;

-- 3. Show products with business-friendly column aliases.
SELECT
    product_id AS product_code,
    name AS product_name,
    category AS product_category,
    price AS unit_price,
    stock_quantity AS units_in_stock
FROM products
ORDER BY product_name;

-- 4. Calculate inventory value for each product.
SELECT
    product_id,
    name AS product_name,
    price AS unit_price,
    stock_quantity AS units_in_stock,
    price * stock_quantity AS inventory_value
FROM products
ORDER BY inventory_value DESC;

-- 5. Calculate line item totals using quantity and item price.
SELECT
    order_item_id,
    order_id,
    product_id,
    quantity,
    item_price AS unit_price,
    quantity * item_price AS line_total
FROM order_items
ORDER BY order_id, order_item_id;

-- 6. Format customer contact details in one readable column.
SELECT
    customer_id,
    CONCAT(name, ' <', email, '>') AS customer_contact,
    CONCAT('Phone: ', COALESCE(phone, 'Not provided')) AS phone_display
FROM customers
ORDER BY name;

-- 7. Format product labels with category and price.
SELECT
    product_id,
    CONCAT(name, ' - ', category) AS product_label,
    CONCAT('Price: ', price) AS price_display,
    CONCAT('Stock: ', stock_quantity, ' units') AS stock_display
FROM products
ORDER BY category, name;

-- 8. Format order date and time for reporting.
SELECT
    order_id,
    customer_id,
    DATE_FORMAT(order_date, '%d-%m-%Y') AS order_date,
    DATE_FORMAT(order_date, '%h:%i %p') AS order_time,
    status AS order_status,
    total_amount
FROM orders
ORDER BY order_date DESC;

-- 9. Format product added date by month and year.
SELECT
    product_id,
    name AS product_name,
    category,
    DATE_FORMAT(added_on, '%M %Y') AS added_month
FROM products
ORDER BY added_on DESC;

-- 10. List products that are out of stock.
SELECT
    product_id,
    name AS product_name,
    category,
    price,
    stock_quantity
FROM products
WHERE stock_quantity = 0
ORDER BY name;

-- 11. List low-stock products that need restocking.
SELECT
    product_id,
    name AS product_name,
    category,
    price,
    stock_quantity
FROM products
WHERE stock_quantity BETWEEN 1 AND 20
ORDER BY stock_quantity ASC, name;

-- 12. Filter products by category and price range.
SELECT
    product_id,
    name AS product_name,
    category,
    price,
    stock_quantity
FROM products
WHERE category = 'Electronics'
  AND price BETWEEN 1000 AND 5000
ORDER BY price DESC;

-- 13. Find products with high stock and affordable prices.
SELECT
    product_id,
    name AS product_name,
    category,
    price,
    stock_quantity
FROM products
WHERE stock_quantity >= 100
  AND price < 2000
ORDER BY category, price;

-- 14. Find product reviews where review text is missing.
SELECT
    review_id,
    product_id,
    customer_id,
    rating,
    review_text,
    review_date
FROM product_reviews
WHERE review_text IS NULL;

-- 15. Find orders where total amount has been recorded.
SELECT
    order_id,
    customer_id,
    status AS order_status,
    total_amount,
    DATE_FORMAT(order_date, '%Y-%m-%d %H:%i:%s') AS order_timestamp
FROM orders
WHERE total_amount IS NOT NULL
ORDER BY order_date DESC;
