-- CRAFT360: DATA EXPLORATION
-- Customer Record Validation
-- Verify imported customer records
-- =====================================================

-- Total number of customer records
SELECT COUNT(*) AS total_customers
FROM customers;

-- Check for duplicate customer IDs
SELECT
    "Customer ID",
    COUNT(*) AS duplicate_count
FROM customers
GROUP BY "Customer ID"
HAVING COUNT(*) > 1;

-- Check for missing customer IDs
SELECT COUNT(*) AS missing_customer_ids
FROM customers
WHERE "Customer ID" IS NULL
   OR TRIM("Customer ID") = '';