-- 02. Customer Value Segmentation
-- Business Question: How do customer value and churn differ across low, medium, and high CLTV segments?
-- =====================================================

WITH customer_value AS (
    SELECT
        "Customer ID",
        "CLTV",
        "Total Revenue",
        "Churn Label",

        NTILE(3) OVER (
            ORDER BY "CLTV"
        ) AS value_segment

    FROM customers
)

SELECT
    CASE
        WHEN value_segment = 1 THEN 'Low Value'
        WHEN value_segment = 2 THEN 'Medium Value'
        ELSE 'High Value'
    END AS customer_value_segment,

    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE "Churn Label" = 'Yes'
    ) AS churned_customers,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE "Churn Label" = 'Yes'
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage,

    ROUND(
        AVG("CLTV")::numeric,
        2
    ) AS average_cltv,

    ROUND(
        AVG("Total Revenue")::numeric,
        2
    ) AS average_customer_revenue

FROM customer_value

GROUP BY value_segment

ORDER BY value_segment;

-- BUSINESS INSIGHTS
-- =====================================================

-- 1. Low-value customers have the highest churn rate at 34.37%, compared to 21.26% for high-value customers.

-- 2. High-value customers have the highest average CLTV score at $5,674.78.

-- 3. Average recorded revenue increases across the value segments.

-- 4. Low-value customers may benefit from targeted engagement and retention strategies.

-- 5. High-value customers may warrant additional retention attention to protect their revenue contribution.