# Craft360 – Customer Analytics & Data Engineering Project

## 1. Project Overview

Craft360 is an end-to-end customer analytics project. It is focused on understanding customer behavior, identifying churn patterns, and developing meaningful customer segments.

The project uses Python to extract, clean, and validate raw customer data before loading it into a PostgreSQL database for structured SQL analysis.

Through SQL queries, the project explores customer revenue, churn patterns, customer lifetime value (CLTV), and customer segments to identify business insights and data quality issues.

## 2. Business Objectives

- Build a Python ETL workflow to inspect, clean, and transform raw customer data.
- Design and populate a relational PostgreSQL database.
- Perform SQL-based data exploration and aggregation.
- Analyze customer churn, revenue, and retention patterns.
- Apply customer segmentation using age, value, and tenure.
- Implement data quality checks to validate customer records and business rules.

## 3. Technology Stack

- **Programming:** Python, SQL
- **Data Processing:** Pandas
- **Database:** PostgreSQL
- **Database Management:** pgAdmin 4
- **Version Control:** Git and GitHub

## 4. Project Workflow

1. **Data Inspection:** Examine the raw customer dataset and identify missing values, duplicates, and data inconsistencies.
2. **Data Cleaning:** Use Python and Pandas to standardize missing values and validate customer records.
3. **Database Development:** Create a PostgreSQL database and customer table to store the cleaned dataset.
4. **SQL Analysis:** Perform data exploration, aggregations, and window function analysis.
5. **Business Analysis:** Examine customer churn, revenue, and retention trends.
6. **Customer Segmentation:** Analyze customers by age, customer value, and tenure.
7. **Data Quality:** Perform validation checks on customer identifiers, missing values, numerical fields, and business rules.

## 5. Key Business Findings

The SQL analysis identified several important customer behavior and retention patterns:

- **Overall Churn:** 26.54% of customers had churned.
- **Contract Type:** Month-to-month customers had a 45.84% churn rate, compared with 10.71% for one-year contracts and 2.55% for two-year contracts.
- **Customer Tenure:** Customers with 0–12 months of tenure had a 47.44% churn rate, compared with 9.51% among customers with 49+ months of tenure.
- **Internet Service:** Fiber optic customers had a 40.72% churn rate, the highest among the internet service categories.
- **Customer Value:** Low-value customers had a 34.37% churn rate, compared with 21.26% among high-value customers.

These findings highlight relationships between customer tenure, contract structure, service type, and retention. They also identify customer segments that may benefit from targeted retention strategies.

## 6. Data Cleaning and ETL

The Python ETL workflow was developed using Pandas to inspect, clean, and prepare the original customer dataset for database analysis.

Key processing steps included:

- Inspected the original dataset, including its dimensions, data types, missing values, and duplicate records.
- Identified missing values across customer attributes and evaluated whether they represented actual data quality issues or non-applicable values.
- Standardized missing values in Offer, Internet Type, Churn Category, and Churn Reason.
- Preserved the original dataset while exporting a separate cleaned CSV file.
- Validated customer identifiers, data types, and customer status consistency before database loading.

The cleaned dataset retained all 7,043 customer records and 50 columns.

## 7. Data Quality and Validation

Data quality checks were performed using Python and SQL to verify the reliability and consistency of customer records.

Validation activities included:

- **Customer Identifiers:** Checked for null values, duplicate identifiers, and blank customer IDs.
- **Missing Values:** Examined missing and blank values across key customer attributes.
- **Numeric Validation:** Reviewed numerical fields for invalid or unexpected values.
- **Business Rule Validation:** Checked consistency between customer status and churn labels, internet service classifications, and churn reason records.
- **Database Validation:** Confirmed that customer identifiers were unique and that all 7,043 records were successfully loaded into PostgreSQL.

These checks helped establish a consistent dataset for downstream analysis.

## 8. Project Structure

```text
Craft360/
│
├── python/
│   ├── inspect_telco.py
│   └── clean_telco.py
│
├── sql/
│   ├── 01_database_setup/
│   ├── 02_data_exploration/
│   ├── 03_aggregations/
│   ├── 04_window_functions/
│   ├── 05_business_analysis/
│   ├── 06_customer_segmentation/
│   └── 07_data_quality/
│
├── documentation/
│
├── README.md
└── .gitignore
└── requirements.txt
```

Note: Local virtual environments, raw datasets, and generated output files are excluded from version control.

## 9. How to Run the Project

1. Clone the repository to your local machine.
2. Download the original dataset from the source listed below and place it in the `data/` directory.
3. Create and activate a Python virtual environment.
4. Install the required Python dependencies.
5. Run the inspection and cleaning scripts in the `python/` directory.
6. Create a PostgreSQL database and execute the database setup script in `sql/01_database_setup/`.
7. Import the cleaned dataset into the PostgreSQL customer table.
8. Execute the SQL scripts in sequence to reproduce the analysis.

## 10. Dataset Source

The project uses the Telco Customer Churn dataset, containing 7,043 customer records and 50 attributes.

The dataset includes customer demographics, account information, services, billing details, revenue, customer lifetime value, and churn information.

The original dataset is kept separate from the published project repository. Users should obtain the dataset from Dataset: https://www.kaggle.com/datasets/blastchar/telco-customer-churn?utm_source=chatgpt.com and review its applicable usage and redistribution terms before using it.
