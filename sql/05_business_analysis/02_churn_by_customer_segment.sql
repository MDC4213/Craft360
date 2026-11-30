-- 02. Customer Churn by Customer Segment
-- Business Question: Which customer groups have the highest churn rates?
-- =====================================================

SELECT
    "Contract",

    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE "Churn Label" = 'Yes'
    ) AS churned_customers,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE "Churn Label" = 'Yes'
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage

FROM customers

GROUP BY "Contract"

ORDER BY churn_rate_percentage DESC;


-- BUSINESS INSIGHTS
-- =====================================================

-- 1. Month-to-month customers have the highest churn rate at 45.84%.

-- 2. One-year contract customers have a churn rate of 10.71%, while two-year customers have a rate of only 2.55%.

-- 3. Longer-term contracts are associated with substantially stronger customer retention.

-- 4. Month-to-month customers represent a priority segment for targeted retention strategies; better onboarding experiences, intorducing pricing, and improved early engagement.
