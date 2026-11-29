cat > dq_engine/rules/check_null_customer_name.sql <<'EOF'
-- Rule: check_null_customer_name
-- Description: Identify customers with missing names
-- Rule Type: Completeness

SELECT
    customer_id,
    customer_name
FROM customers
WHERE customer_name IS NULL;
EOF
