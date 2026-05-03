SELECT order_details.*,
    (SELECT orders.customer_id FROM orders WHERE orders.order_id = order_details.order_id) as customer_id
FROM order_details;

SELECT * FROM order_details
WHERE order_id IN (SELECT order_id FROM orders WHERE shipper_id = 3);

SELECT order_id, AVG(quantity) as avg_quantity
FROM (SELECT * FROM order_details WHERE quantity > 10) as filtered
GROUP BY order_id;

WITH temp AS (
    SELECT * FROM order_details WHERE quantity > 10
)
SELECT order_id, AVG(quantity) as avg_quantity
FROM temp
GROUP BY order_id;

DROP FUNCTION IF EXISTS divide;

DELIMITER //
CREATE FUNCTION divide(a FLOAT, b FLOAT) RETURNS FLOAT
DETERMINISTIC
BEGIN
    RETURN a / b;
END //
DELIMITER ;

SELECT order_id, quantity, divide(quantity, 3) as divided
FROM order_details;