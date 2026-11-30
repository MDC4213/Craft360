import pandas as pd
from pathlib import Path

# STEP 1: EXTRACT THE RAW DATA

# Find the main project folder
project_folder = Path(__file__).resolve().parent.parent

# Locate the original CSV file
input_file = project_folder / "data" / "telco.csv"

# Load the CSV into a pandas DataFrame
df = pd.read_csv(input_file)

print("RAW DATA SUCCESSFULLY LOADED")
print("Original dataset dimensions:", df.shape)


# STEP 2: TRANSFORM THE DATA

# Replace missing promotional offers
df["Offer"] = df["Offer"].fillna("No Offer Recorded")

# Replace missing internet types
df["Internet Type"] = df["Internet Type"].fillna("No Internet Service")

# Replace missing churn categories
df["Churn Category"] = df["Churn Category"].fillna("Not Applicable")

# Replace missing churn reasons
df["Churn Reason"] = df["Churn Reason"].fillna("Not Applicable")

print("\nDATA TRANSFORMATION COMPLETE")

# Check whether missing values remain
print("\nMISSING VALUES AFTER CLEANING")
print(df.isnull().sum())

# Confirm that the number of records has not changed
print("\nCLEANED DATASET DIMENSIONS")
print(df.shape)



# STEP 3: VALIDATE THE DATA

print("\nCUSTOMER ID VALIDATION")

# Check for missing customer IDs
print("Missing Customer IDs:", df["Customer ID"].isna().sum())

# Check for duplicate customer IDs
print("Duplicate Customer IDs:", df["Customer ID"].duplicated().sum())

# Check for blank customer IDs
print(
    "Blank Customer IDs:",
    df["Customer ID"].astype("string").str.strip().eq("").sum()
)


# CHECK IMPORTANT NUMERIC DATA TYPES

print("\nNUMERIC DATA TYPE VALIDATION")

numeric_columns = [
    "Age",
    "Number of Dependents",
    "Tenure in Months",
    "Monthly Charge",
    "Total Charges",
    "Total Revenue",
    "CLTV"
]

for column in numeric_columns:
    print(f"{column}: {df[column].dtype}")


# CHECK CUSTOMER STATUS AGAINST CHURN LABEL

print("\nCHURN CONSISTENCY VALIDATION")

status_mismatch = (
    (df["Customer Status"] == "Churned") !=
    (df["Churn Label"] == "Yes")
)

print("Customer Status / Churn Label mismatches:", status_mismatch.sum())



# STEP 4: EXPORT THE CLEANED DATA

# Create the output folder if it does not already exist
output_folder = project_folder / "output"
output_folder.mkdir(parents=True, exist_ok=True)

# Define where the cleaned CSV will be saved
output_file = output_folder / "cleaned_telco.csv"

# Export the cleaned DataFrame
df.to_csv(output_file, index=False)

print("\nDATA EXPORT COMPLETE")
print("Cleaned file saved to:", output_file)
print("Exported records:", len(df))
