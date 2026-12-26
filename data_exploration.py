import pandas as pd

df = pd.read_excel("Dataset/Online Retail.xlsx")

print("First 5 Rows:")
print(df.head())

print("Dataset Shape:")
print(df.shape)

print("Missing Values:")
print(df.isnull().sum())