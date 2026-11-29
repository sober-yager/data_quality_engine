-- Rule: Check for duplicate customer emails
-- Purpose: Ensure customer_email is unique for each customer

SELECT
    customer_email,
    COUNT(*) as duplicate_count
FROM customers
GROUP BY customer_email
HAVING COUNT(*) > 1;