-- CRAFT360: DATA EXPLORATION
-- Customer Data Preview
-- Inspect customer attributes and distributions
-- =====================================================

-- Preview the first 15 customers
SELECT *
FROM customers
LIMIT 15;

-- Examine available customer statuses
SELECT DISTINCT
    "Customer Status"
FROM customers;

-- Count customers by status
SELECT
    "Customer Status",
    COUNT(*) AS customer_count
FROM customers
GROUP BY "Customer Status"
ORDER BY customer_count DESC;

-- Examine customer tenure
SELECT
    MIN("Tenure in Months") AS minimum_tenure,
    MAX("Tenure in Months") AS maximum_tenure,
    ROUND(AVG("Tenure in Months")::numeric, 2) AS average_tenure
FROM customers;