-- CRAFT360: WINDOW FUNCTIONS
-- Revenue by Customer Status
-- Calculate group revenue while retaining individual customer records.
-- =====================================================

SELECT
    "Customer ID",
    "Customer Status",
    "Total Revenue",

    SUM("Total Revenue") OVER (
        PARTITION BY "Customer Status"
    ) AS status_total_revenue

FROM customers
ORDER BY "Customer Status", "Total Revenue" DESC;

-- PARTITION BY EXPLANATION:
-- 1. Separates customers by Customer Status.
-- 2. Calculates total revenue for each group.
-- 3. Displays the group total on every customer row.
-- 4. Preserves individual customer records.
