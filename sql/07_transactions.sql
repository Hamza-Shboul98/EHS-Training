USE store_db;

-- Training example: create an order using a transaction.
-- Product IDs and prices are fixed for demonstration purposes.

DROP PROCEDURE IF EXISTS create_test_order;

DELIMITER $$

CREATE PROCEDURE create_test_order(
    IN p_mouse_quantity INT
)
BEGIN
    DECLARE v_order_id INT;

    -- Automatically roll back on any SQL error
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Validate requested quantity
    IF p_mouse_quantity IS NULL OR p_mouse_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid quantity';
    END IF;

    -- Create a new order
    INSERT INTO orders (user_id, status, total)
    VALUES (2, 'pending', 70 + (p_mouse_quantity * 15));

    SET v_order_id = LAST_INSERT_ID();

    -- Decrease keyboard stock if available
    UPDATE products
    SET stock = stock - 2
    WHERE id = 4 AND stock >= 2;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Insufficient keyboard stock';
    END IF;

    -- Insert keyboard order item
    INSERT INTO order_items
        (order_id, product_id, quantity, unit_price)
    VALUES
        (v_order_id, 4, 2, 35.00);

    -- Decrease mouse stock if available
    UPDATE products
    SET stock = stock - p_mouse_quantity
    WHERE id = 5 AND stock >= p_mouse_quantity;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Insufficient mouse stock';
    END IF;

    -- Insert mouse order item
    INSERT INTO order_items
        (order_id, product_id, quantity, unit_price)
    VALUES
        (v_order_id, 5, p_mouse_quantity, 15.00);

    -- Save all changes
    COMMIT;

END$$

DELIMITER ;

-- Success test: requires sufficient stock
-- CALL create_test_order(2);

-- Failure test: requires mouse stock below 100
-- CALL create_test_order(100);