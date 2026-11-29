-- Rule: Check for Null order date value
-- Purpose: Ensure all orders have a valid order date

SELECT  
    COUNT(*)
FROM orders
WHERE order_date IS NULL;