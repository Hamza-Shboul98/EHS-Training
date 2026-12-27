USE store_db;

-- 1. List products with their categories
SELECT p.id, p.name, p.price, c.name AS category
FROM products p
INNER JOIN categories c ON p.category_id = c.id;


-- 2. List all categories, including empty categories
SELECT c.name AS category, p.name AS product
FROM categories c
LEFT JOIN products p ON c.id = p.category_id;


-- 3. List orders with customer name and item count
SELECT o.id AS order_id,
       u.name AS customer,
       o.status,
       o.total,
       COUNT(oi.id) AS item_count
FROM orders o
INNER JOIN users u ON o.user_id = u.id
LEFT JOIN order_items oi ON o.id = oi.order_id
GROUP BY o.id, u.name, o.status, o.total;


-- 4. Display order details
SELECT oi.order_id,
       p.name AS product,
       oi.quantity,
       oi.unit_price,
       oi.quantity * oi.unit_price AS line_total
FROM order_items oi
INNER JOIN products p ON oi.product_id = p.id
ORDER BY oi.order_id;


-- 5. Calculate total sales per category
SELECT c.name AS category,
       SUM(oi.quantity * oi.unit_price) AS total_sales
FROM categories c
INNER JOIN products p ON c.id = p.category_id
INNER JOIN order_items oi ON p.id = oi.product_id
INNER JOIN orders o ON oi.order_id = o.id
WHERE o.status IN ('paid', 'shipped')
GROUP BY c.id, c.name
ORDER BY total_sales DESC;


-- 6. Top 5 best-selling products
SELECT p.name,
       SUM(oi.quantity) AS total_sold
FROM products p
INNER JOIN order_items oi ON p.id = oi.product_id
INNER JOIN orders o ON oi.order_id = o.id
WHERE o.status IN ('paid', 'shipped')
GROUP BY p.id, p.name
ORDER BY total_sold DESC, p.id
LIMIT 5;


-- 7. Customers who spent more than 100
SELECT u.id, u.name,
       SUM(o.total) AS total_spent
FROM users u
INNER JOIN orders o ON u.id = o.user_id
WHERE o.status IN ('paid', 'shipped')
GROUP BY u.id, u.name
HAVING SUM(o.total) > 100
ORDER BY total_spent DESC;


-- 8. Products that have never been ordered
SELECT p.id, p.name
FROM products p
LEFT JOIN order_items oi ON p.id = oi.product_id
WHERE oi.id IS NULL;


-- 9. Calculate monthly revenue
SELECT DATE_FORMAT(created_at, '%Y-%m') AS revenue_month,
       SUM(total) AS monthly_revenue
FROM orders
WHERE status IN ('paid', 'shipped')
GROUP BY DATE_FORMAT(created_at, '%Y-%m')
ORDER BY revenue_month;