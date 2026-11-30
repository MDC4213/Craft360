-- 03. Customer Tenure Segmentation
-- Business Question: How do tenure groups differ in revenue, CLTV, and customer churn?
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
	) AS churn_rate_percentage,

	ROUND(
		AVG("Total Revenue")::numeric,
		2
	) AS average_customer_revenue,

	ROUND(
		AVG("CLTV")::numeric,
		2
	) AS average_customer_cltv

FROM customers

GROUP BY 1

ORDER BY MIN("Tenure in Months");


-- BUSINESS INSIGHTS
-- =====================================================

-- 1. Customers with 0-12 months of tenure have the highest churn rate at 47.44%.

-- 2. Customers with 49+ months of tenure have the lowest churn rate at 9.51%.

-- 3. Average historical revenue increases with tenure, rising from $387.91 for newer customers to $6,170.51 for customers with 49+ months.

-- 4. The 49+ month customer segment has the highest average CLTV score at $5,222.87.

-- 5. Early customer retention may be an important opportunity to increase long-term customer value.