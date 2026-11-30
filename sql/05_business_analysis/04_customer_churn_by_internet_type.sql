-- 04. Customer Churn by Internet Service Type
-- Business Question: Which internet service types have the highest churn?
-- =====================================================

SELECT
	"Internet Type",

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

GROUP BY "Internet Type"

ORDER BY churn_rate_percentage DESC;


-- BUSINESS INSIGHTS
-- =====================================================

-- 1. Fiber Optic customers have the highest churn rate at 40.72%, representing 1,236 churned customers.

-- 2. Cable customers have a churn rate of 25.66%, while DSL customers have a churn rate of 18.58%.

-- 3. Customers without internet service have the lowest churn rate at 7.40%.

-- 4. Fiber Optic customers may represent an important retention opportunity. Further analysis could investigate pricing, service quality, and support.