-- CRAFT360: WINDOW FUNCTIONS
-- Query 03: Customer Revenue Ranking
-- Purpose: Rank customers within each status group.
-- =====================================================

SELECT
	"Customer ID",
	"Customer Status",
	"Total Revenue",

	Rank() OVER (
		PARTITION BY "Customer Status"
		ORDER BY "Total Revenue" DESC
	) AS revenue_rank

FROM customers
ORDER BY "Customer Status", revenue_rank;