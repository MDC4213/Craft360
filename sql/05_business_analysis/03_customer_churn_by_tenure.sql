-- 03. Customer Churn by Tenure
-- Business Question: Are newer customers more likely to churn?
-- =====================================================

SELECT
    CASE
        WHEN "Tenure in Months" <= 12 THEN '0-12 Months'
        WHEN "Tenure in Months" <= 24 THEN '13-24 Months'
        WHEN "Tenure in Months" <= 48 THEN '25-48 Months'
        ELSE '49+ Months'
    END AS tenure_group,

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

GROUP BY 1

ORDER BY
    MIN("Tenure in Months");


-- BUSINESS INSIGHTS
-- =====================================================

-- 1. Customers with 0-12 months of tenure have the highest churn rate at 47.44%.

-- 2. Churn rates decline as customer tenure increases, reaching 9.51% among customers with 49+ months.

-- 3. Early customer retention may be an important opportunity for improving customer lifetime value.