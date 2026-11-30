-- Numeric Data Validation
-- Identify invalid or unexpected numerical values in customer records.

-- 1. Validate customer age.
SELECT
    COUNT(*) FILTER (
        WHERE "Age" < 0
    ) AS negative_ages,
    COUNT(*) FILTER (
        WHERE "Age" = 0
    ) AS zero_ages,
    COUNT(*) FILTER (
        WHERE "Age" > 120
    ) AS unrealistic_ages
FROM customers;


-- 2. Validate customer tenure.
SELECT
    COUNT(*) FILTER (
        WHERE "Tenure in Months" < 0
    ) AS negative_tenure,
    COUNT(*) FILTER (
        WHERE "Tenure in Months" > 100
    ) AS excessive_tenure
FROM customers;


-- 3. Validate monthly charges.
SELECT
    COUNT(*) FILTER (
        WHERE "Monthly Charge" < 0
    ) AS negative_monthly_charges,
    COUNT(*) FILTER (
        WHERE "Monthly Charge" = 0
    ) AS zero_monthly_charges
FROM customers;


-- 4. Validate total revenue.
SELECT
    COUNT(*) FILTER (
        WHERE "Total Revenue" < 0
    ) AS negative_total_revenue,
    COUNT(*) FILTER (
        WHERE "Total Revenue" = 0
    ) AS zero_total_revenue
FROM customers;


-- 5. Validate customer lifetime value (CLTV).
SELECT
    COUNT(*) FILTER (
        WHERE "CLTV" < 0
    ) AS negative_cltv,
    COUNT(*) FILTER (
        WHERE "CLTV" = 0
    ) AS zero_cltv
FROM customers;