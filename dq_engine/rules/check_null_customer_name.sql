
-- Rule: check_null_customer_name
-- Description: Identify customers with missing names
-- Rule Type: Completeness

SELECT
    COUNT(*) as null_customer_name_count,
    COUNT(*)*1.0/(SELECT COUNT(*) FROM customers) as null_customer_name_percentage
FROM customers
WHERE customer_name IS NULL
AND is_active = 1;

