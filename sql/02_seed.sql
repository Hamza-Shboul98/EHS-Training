USE store_db;

-- 1. Insert 5 users
INSERT INTO users (id, name, email, password, role)
VALUES
(1, 'Admin User', 'admin@example.com', 'demo_only', 'admin'),
(2, 'Ahmad Ali', 'ahmad@example.com', 'demo_only', 'customer'),
(3, 'Mohammad Omar', 'mohammad@example.com', 'demo_only', 'customer'),
(4, 'Sara Khaled', 'sara@example.com', 'demo_only', 'customer'),
(5, 'Omar Hassan', 'omar@example.com', 'demo_only', 'customer');

-- 2. Insert 4 categories
INSERT INTO categories (id, name)
VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Books'),
(4, 'Accessories');

-- 3. Insert 20 products
INSERT INTO products
(id, category_id, name, description, price, stock, image)
VALUES
(1, 1, 'Laptop', 'Portable computer', 650.00, 15, 'laptop.jpg'),
(2, 1, 'Smartphone', 'Android smartphone', 300.00, 25, 'phone.jpg'),
(3, 1, 'Headphones', 'Wireless headphones', 45.00, 40, 'headphones.jpg'),
(4, 1, 'Keyboard', 'Mechanical keyboard', 35.00, 30, 'keyboard.jpg'),
(5, 1, 'Mouse', 'Wireless mouse', 15.00, 50, 'mouse.jpg'),

(6, 2, 'T-Shirt', 'Cotton t-shirt', 12.00, 60, 'tshirt.jpg'),
(7, 2, 'Jeans', 'Blue jeans', 25.00, 35, 'jeans.jpg'),
(8, 2, 'Jacket', 'Winter jacket', 50.00, 20, 'jacket.jpg'),
(9, 2, 'Shoes', 'Casual shoes', 40.00, 30, 'shoes.jpg'),
(10, 2, 'Hoodie', 'Cotton hoodie', 30.00, 25, 'hoodie.jpg'),

(11, 3, 'SQL Basics', 'Introduction to SQL', 20.00, 40, 'sql.jpg'),
(12, 3, 'PHP Guide', 'PHP programming guide', 25.00, 30, 'php.jpg'),
(13, 3, 'HTML and CSS', 'Web development basics', 18.00, 35, 'html-css.jpg'),
(14, 3, 'Clean Code', 'Software development book', 35.00, 20, 'clean-code.jpg'),
(15, 3, 'Database Design', 'Database design concepts', 28.00, 25, 'database.jpg'),

(16, 4, 'Watch', 'Digital watch', 45.00, 20, 'watch.jpg'),
(17, 4, 'Backpack', 'Laptop backpack', 30.00, 30, 'backpack.jpg'),
(18, 4, 'Wallet', 'Leather wallet', 15.00, 40, 'wallet.jpg'),
(19, 4, 'Sunglasses', 'Classic sunglasses', 20.00, 25, 'sunglasses.jpg'),
(20, 4, 'Phone Case', 'Protective phone case', 10.00, 50, 'case.jpg');

-- 4. Insert 10 orders
INSERT INTO orders (id, user_id, status, total, created_at)
VALUES
(1, 2, 'paid',      0, '2026-10-05 10:00:00'),
(2, 3, 'shipped',   0, '2026-10-12 11:00:00'),
(3, 4, 'paid',      0, '2026-10-20 12:00:00'),
(4, 5, 'pending',   0, '2026-11-02 09:00:00'),
(5, 2, 'shipped',   0, '2026-11-08 10:00:00'),
(6, 3, 'cancelled', 0, '2026-11-15 13:00:00'),
(7, 4, 'paid',      0, '2026-11-22 14:00:00'),
(8, 5, 'shipped',   0, '2026-12-01 10:00:00'),
(9, 2, 'paid',      0, '2026-12-10 11:00:00'),
(10, 3, 'pending',  0, '2026-12-20 12:00:00');

-- 5. Insert 25 order items
INSERT INTO order_items
(id, order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 1, 650.00),
(2, 1, 5, 2, 15.00),
(3, 1, 17, 1, 30.00),

(4, 2, 2, 1, 300.00),
(5, 2, 3, 2, 45.00),
(6, 2, 20, 1, 10.00),

(7, 3, 6, 3, 12.00),
(8, 3, 7, 2, 25.00),
(9, 3, 9, 1, 40.00),

(10, 4, 11, 2, 20.00),
(11, 4, 12, 1, 25.00),
(12, 4, 13, 1, 18.00),

(13, 5, 4, 2, 35.00),
(14, 5, 5, 3, 15.00),
(15, 5, 3, 1, 45.00),

(16, 6, 8, 1, 50.00),
(17, 6, 10, 2, 30.00),

(18, 7, 14, 2, 35.00),
(19, 7, 15, 1, 28.00),

(20, 8, 16, 1, 45.00),
(21, 8, 18, 2, 15.00),

(22, 9, 2, 1, 300.00),
(23, 9, 3, 2, 45.00),

(24, 10, 6, 2, 12.00),
(25, 10, 11, 1, 20.00);

-- 6. Calculate the total amount of each order
UPDATE orders
SET total = (
    SELECT SUM(quantity * unit_price)
    FROM order_items
    WHERE order_items.order_id = orders.id
);