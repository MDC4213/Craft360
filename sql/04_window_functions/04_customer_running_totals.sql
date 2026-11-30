-- CRAFT360: WINDOW FUNCTIONS
-- Query 04: Customer Revenue Running Totals
-- Purpose: Calculate cumulative revenue by status.
-- =====================================================

SELECT
	"Customer ID",
	"Customer Status",
	"Tenure in Months",
	"Total Revenue",

	SUM("Total Revenue") OVER (
		PARTITION BY "Customer Status"
		ORDER BY "Tenure in Months"
		ROWS BETWEEN UNBOUNDED PRECEDING
		AND CURRENT ROW
	) AS cumulative_revenue

FROM customers
ORDER BY
	"Customer Status",
	"Tenure in Months";