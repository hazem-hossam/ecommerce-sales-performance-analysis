import pandas as pd
import numpy as np

# 1. Load Raw Dataset
# Replace 'ecommerce_raw.csv' with your actual dataset filename
df = pd.read_csv('../dataset/ecommerce_raw.csv')

# 2. Data Cleaning & Standardization
df.columns = df.columns.str.strip().str.lower().str.replace(' ', '_').str.replace('-', '_')
df.drop_duplicates(inplace=True)

# Convert dates
df['order_date'] = pd.to_datetime(df['order_date'], errors='coerce')
df['ship_date'] = pd.to_datetime(df['ship_date'], errors='coerce')

# Feature Engineering
df['order_year'] = df['order_date'].dt.year
df['order_month'] = df['order_date'].dt.to_period('M').astype(str)
df['shipping_days'] = (df['ship_date'] - df['order_date']).dt.days
df['profit_margin'] = np.where(df['sales'] > 0, (df['profit'] / df['sales']) * 100, 0)

# 3. Quick Summary Check
print("Total Revenue:", round(df['sales'].sum(), 2))
print("Total Profit:", round(df['profit'].sum(), 2))
print("Average Order Value (AOV):", round(df.groupby('order_id')['sales'].sum().mean(), 2))

# 4. Export Cleaned Dataset for Power BI
df.to_csv('../dataset/ecommerce_cleaned.csv', index=False)
print("Cleaned dataset exported successfully!")
