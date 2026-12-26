import pandas as pd

# Load dataset
df = pd.read_excel("Dataset/Online Retail.xlsx")

print("Original Shape:", df.shape)

# Remove duplicate records
df = df.drop_duplicates()

# Remove missing values
df = df.dropna(subset=["CustomerID", "Description"])

# Convert InvoiceDate into datetime
df["InvoiceDate"] = pd.to_datetime(df["InvoiceDate"])

# Remove cancelled transactions
df = df[~df["InvoiceNo"].astype(str).str.startswith("C")]

# Remove negative quantities and invalid prices
df = df[(df["Quantity"] > 0) & (df["UnitPrice"] > 0)]

# Calculate Revenue
df["Revenue"] = df["Quantity"] * df["UnitPrice"]

# Save cleaned dataset
df.to_csv("Dataset/cleaned_sales.csv", index=False)

print("Cleaned Shape:", df.shape)
print("Total Revenue:", df["Revenue"].sum())
print("Cleaning Completed Successfully!")