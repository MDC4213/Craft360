-- Customer ID Validation
-- Verify customer records have valid and unique identifers.

-- 1. Compare total records, non-null IDs, and unique IDs.
SELECT
    COUNT(*) AS total_customer_records,
    COUNT("Customer ID") AS non_null_customer_ids,
    COUNT(DISTINCT "Customer ID") AS unique_customer_ids
FROM customers;

-- 2. Identify duplicate customer IDs.
SELECT
    "Customer ID",
    COUNT(*) AS duplicate_count
FROM customers
GROUP BY "Customer ID"
HAVING COUNT(*) > 1;

-- 3. Identify blank customer IDs.
SELECT
    COUNT(*) AS blank_customer_ids
FROM customers
WHERE TRIM("Customer ID") = '';
