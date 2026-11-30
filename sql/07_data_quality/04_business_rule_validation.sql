-- Business Rule Validation
-- Verify consistency between customer status, churn labels, and related business rules.

-- 1. Review customer status and churn label distribution.
SELECT
    "Customer Status",
    "Churn Label",
    COUNT(*) AS customer_count
FROM customers
GROUP BY "Customer Status", "Churn Label"
ORDER BY "Customer Status", "Churn Label";


-- 2. Identify inconsistent customer status and churn labels.
SELECT
    "Customer ID",
    "Customer Status",
    "Churn Label"
FROM customers
WHERE
    ("Customer Status" = 'Churned' AND "Churn Label" <> 'Yes')
    OR
    ("Customer Status" IN ('Stayed', 'Joined') AND "Churn Label" <> 'No');


-- 3. Validate customer age and tenure against basic business rules.
SELECT
    COUNT(*) FILTER (
        WHERE "Age" < 0 OR "Age" > 120
    ) AS invalid_age_records,
    COUNT(*) FILTER (
        WHERE "Tenure in Months" < 0
    ) AS invalid_tenure_records
FROM customers;


-- 4. Verify that customers with no internet service are correctly classified by Internet Type.
SELECT
    COUNT(*) AS inconsistent_internet_records
FROM customers
WHERE
    ("Internet Service" = 'No'
        AND "Internet Type" <> 'No Internet Service')
    OR
    ("Internet Service" = 'Yes'
        AND "Internet Type" = 'No Internet Service');


-- 5. Verify that churned customers have a recorded churn reason.
SELECT
    COUNT(*) AS churned_customers_without_reason
FROM customers
WHERE
    "Churn Label" = 'Yes'
    AND (
        "Churn Reason" IS NULL
        OR TRIM("Churn Reason") = ''
        OR "Churn Reason" = 'Not Applicable'
    );
