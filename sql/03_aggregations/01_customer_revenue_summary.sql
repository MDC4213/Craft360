-- CRAFT360: CUSTOMER AGGREGATIONS
-- Customer Revenue Summary
-- Business Question:
-- How much revenue does each customer status generate?
-- =====================================================

SELECT
    "Customer Status",
    COUNT(*) AS customer_count,
    SUM("Total Revenue") AS total_revenue,
    ROUND(AVG("Total Revenue")::numeric, 2) AS average_revenue
FROM customers
GROUP BY "Customer Status"
ORDER BY total_revenue DESC;

-- BUSINESS OBSERVATIONS:
-- 1. Stayed customers generate the most recorded revenue.
-- 2. Churned customers represent historical revenue.
-- 3. Joined customers have lower recorded revenue, potentially reflecting shorter tenure.