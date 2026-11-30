import pandas as pd

# Load the Telco Customer Churn dataset
df = pd.read_csv("data/telco.csv")

# Display the first five customer records
print("\nFIRST FIVE CUSTOMER RECORDS")
print(df.head())

# Display the number of rows and columns
print("\nDATASET DIMENSIONS")
print("Rows and columns:", df.shape)

# Display all column names
print("\nDATASET COLUMN NAMES")
print(df.columns.tolist())

# DATA QUALITY CHECKS ____________________________________________________

print("\nMISSING VALUES")
print(df.isnull().sum())

print("\nDUPLICATE RECORDS")
print(df.duplicated().sum())

print("\nCUSTOMER STATUS BREAKDOWN")
print(df["Customer Status"].value_counts())

print("\nCHURN BREAKDOWN")
print(df["Churn Label"].value_counts())

# INVESTIGATE MISSING VALUES____________________________________________

print("\nMISSING OFFER BY CUSTOMER STATUS")
print(pd.crosstab(df["Customer Status"], df["Offer"], dropna=False))

print("\nMISSING INTERNET TYPE BY INTERNET SERVICE")
print(pd.crosstab(df["Internet Service"], df["Internet Type"], dropna=False))

print("\nMISSING CHURN REASON BY CUSTOMER CHURN STATUS")
print(pd.crosstab(df["Customer Status"], df["Churn Reason"], dropna=False))
