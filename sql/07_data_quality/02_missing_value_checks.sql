-- Missing Value Validation
-- Identify missing or blank values in important customer fields.

-- 1. Check missing demographic information.
SELECT
    COUNT(*) FILTER (
        WHERE "Gender" IS NULL OR TRIM("Gender") = ''
    ) AS missing_gender,
    COUNT(*) FILTER (
        WHERE "Age" IS NULL
    ) AS missing_age
FROM customers;


-- 2. Check missing customer relationship information.
SELECT
    COUNT(*) FILTER (
        WHERE "Tenure in Months" IS NULL
    ) AS missing_tenure,
    COUNT(*) FILTER (
        WHERE "Contract" IS NULL OR TRIM("Contract") = ''
    ) AS missing_contract
FROM customers;


-- 3. Check missing financial information.
SELECT
    COUNT(*) FILTER (
        WHERE "Monthly Charge" IS NULL
    ) AS missing_monthly_charge,
    COUNT(*) FILTER (
        WHERE "Total Revenue" IS NULL
    ) AS missing_total_revenue
FROM customers;


-- 4. Check missing customer status and churn information.
SELECT
    COUNT(*) FILTER (
        WHERE "Customer Status" IS NULL OR TRIM("Customer Status") = ''
    ) AS missing_customer_status,
    COUNT(*) FILTER (
        WHERE "Churn Label" IS NULL OR TRIM("Churn Label") = ''
    ) AS missing_churn_label
FROM customers;