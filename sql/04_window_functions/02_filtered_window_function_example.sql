-- CRAFT360: WINDOW FUNCTIONS
-- Filtered Revenue Window Function
-- Demonstrate partition totals on a subset of individual customer records.
-- =====================================================

SELECT
	"Customer ID",
	"Customer Status",
	"Total Revenue",

	SUM("Total Revenue") OVER (
		PARTITION BY "Customer Status"
	) AS status_total_revenue

FROM customers

WHERE "Customer Status" = 'Stayed'

ORDER BY "Total Revenue" DESC

LIMIT 10;