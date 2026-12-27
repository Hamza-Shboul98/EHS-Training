USE store_db;

-- Index for product name searches
CREATE INDEX idx_products_name
ON products (name);

-- Composite index for customer orders and status
CREATE INDEX idx_orders_user_status
ON orders (user_id, status);