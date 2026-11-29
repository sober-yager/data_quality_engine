-- Rule: Check for null customer name values
-- Purpose: Ensure customer name is always populated for analytics

SELECT 
    COUNT(*) AS null_customer_name_count,
    COUNT(*)*1.0/(SELECT COUNT(*) FROM customers) AS null_customer_name_percentage
FROM customers
WHERE customer_name IS NULL
AND is_active =1;