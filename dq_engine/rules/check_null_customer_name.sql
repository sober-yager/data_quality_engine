-- Rule: Check for null customer name values
-- Purpose: Ensure customer name is always populated for analytics

SELECT 
    COUNT(*) AS null_customer_name_count
FROM customers
WHERE customer_name IS NULL;