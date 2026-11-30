-- Overall Customer Churn Summary
-- Business Question: What percentage of customers have churned?
-- =====================================================

SELECT
	COUNT(*) AS total_customers,

	COUNT(*) FILTER (
		WHERE "Churn Label" = 'Yes'
	) AS churned_customers,

	ROUND(
		100.0 * COUNT(*) FILTER (
			WHERE "Churn Label" = 'Yes'
		) / NULLIF(COUNT(*), 0),
		2
	) AS chrun_rate_percentage

FROM customers;


-- BUSINESS INSIGHTS
-- =====================================================

-- 1. The dataset contains 7,043 total customers.

-- 2. A total of 1,869 customers have churned, representing approximately 26.54% of all customers.

-- 3. The remaining 5,174 customers have not churned, representing approximately 73.46% of all customers.

-- 4. The overall churn rate provides a baseline for comparing churn across customer segments.