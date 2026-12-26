import pandas as pd
import matplotlib.pyplot as plt

# Load cleaned dataset
df = pd.read_csv("Dataset/cleaned_sales.csv")

# Convert date column
df["InvoiceDate"] = pd.to_datetime(df["InvoiceDate"])

# Total Revenue
print("Total Revenue:", df["Revenue"].sum())

# Total Orders
print("Total Orders:", df["InvoiceNo"].nunique())

# Total Customers
print("Total Customers:", df["CustomerID"].nunique())

# Top 10 Countries
print("\nTop 10 Countries by Revenue:")
print(df.groupby("Country")["Revenue"].sum().sort_values(ascending=False).head(10))

# Top 10 Products
print("\nTop 10 Products:")
print(df.groupby("Description")["Revenue"].sum().sort_values(ascending=False).head(10))

# Monthly Revenue
df["Month"] = df["InvoiceDate"].dt.to_period("M")

monthly_sales = df.groupby("Month")["Revenue"].sum()

print("\nMonthly Revenue:")
print(monthly_sales)

# Monthly Revenue Chart
monthly_sales.plot(kind="line", marker="o")

plt.title("Monthly Sales Revenue")
plt.xlabel("Month")
plt.ylabel("Revenue (£)")
plt.xticks(rotation=45)
plt.tight_layout()

plt.savefig("monthly_sales.png")
plt.show()