-- 01. Customer Age Segmentation
-- Business Question: How do customer revenue and churn differ by age group?
-- =====================================================

SELECT
	CASE
		WHEN "Age" < 25 THEN 'Under 25'
		WHEN "Age" BETWEEN 25 AND 34 THEN '25-34'
		WHEN "Age" BETWEEN 34 AND 44 THEN '35-44'
		WHEN "Age" BETWEEN 44 AND 54 THEN '45-54'
		WHEN "Age" BETWEEN 54 AND 64 THEN '55-64'
		ELSE '65+'
	END AS age_group,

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
	) AS average_customer_cltv

FROM customers

GROUP BY 1

ORDER BY MIN("Age");


-- BUSINESS INSIGHTS
-- =====================================================

-- 1. Customers aged 65+ have the highest churn rate at 41.68%, compared with 20.28% for customers under age 25.

-- 2. Customers aged 65+ also have the highest average recorded revenue at $3,586.10.

-- 3. Customers between ages 25 and 64 have relatively consistent churn rates, ranging from 23.76% to 24.26%.

-- 4. The 65+ customer segment may represent an important retention opportunity because of its higher churn rate and average recorded revenue.