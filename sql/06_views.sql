USE store_db;

-- Create a view for detailed order information
CREATE VIEW vw_order_details AS
SELECT
    o.id AS order_id,
    u.name AS customer_name,
    o.status AS order_status,
    o.created_at AS order_date,
    p.name AS product_name,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS line_total
FROM orders o
INNER JOIN users u ON o.user_id = u.id
INNER JOIN order_items oi ON o.id = oi.order_id
INNER JOIN products p ON oi.product_id = p.id;

-- Retrieve all order details
SELECT *
FROM vw_order_details
ORDER BY order_id;