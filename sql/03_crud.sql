USE store_db;

-- 1. Insert a new product
INSERT INTO products (category_id, name, description, price, stock)
VALUES (1, 'Test Keyboard', 'Product for CRUD testing', 25.00, 10);

SET @product_id = LAST_INSERT_ID();

-- 2. List products by price in descending order
SELECT *
FROM products
ORDER BY price DESC;

-- 3. Update product price and stock
UPDATE products
SET price = 30.00,
    stock = 15
WHERE id = @product_id;

-- Verify the updated product
SELECT *
FROM products
WHERE id = @product_id;

-- 4. Delete the test product
-- ON DELETE RESTRICT prevents deleting products
-- that are referenced by order_items.
DELETE FROM products
WHERE id = @product_id;

-- 5. Search products by name
SELECT *
FROM products
WHERE name LIKE '%Phone%';

-- 6. Pagination: first page
SELECT *
FROM products
ORDER BY id
LIMIT 5 OFFSET 0;

-- Pagination: second page
SELECT *
FROM products
ORDER BY id
LIMIT 5 OFFSET 5;