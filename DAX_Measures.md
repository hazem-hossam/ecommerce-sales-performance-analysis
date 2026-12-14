# 📐 Data Model & DAX Measures (Power BI)

## Star Schema Architecture
- **Fact Table:** `Fact_Sales` (Order ID, Order Date, Ship Date, Customer ID, Product ID, Sales, Quantity, Discount, Profit)
- **Dimension Tables:**
  - `Dim_Date` (Date, Year, Quarter, Month Name, Month Number, Day of Week)
  - `Dim_Customer` (Customer ID, Customer Name, Segment, Region, City, State)
  - `Dim_Product` (Product ID, Product Name, Category, Sub-Category)

---

## Key DAX Measures

```dax
Total Revenue = SUM(Fact_Sales[Sales])

Total Profit = SUM(Fact_Sales[Profit])

Total Orders = DISTINCTCOUNT(Fact_Sales[Order ID])

Profit Margin % = DIVIDE([Total Profit], [Total Revenue], 0)

Average Order Value (AOV) = DIVIDE([Total Revenue], [Total Orders], 0)

Previous Month Revenue = 
CALCULATE(
    [Total Revenue],
    DATEADD(Dim_Date[Date], -1, MONTH)
)

MoM Revenue Growth % = 
DIVIDE(
    [Total Revenue] - [Previous Month Revenue],
    [Previous Month Revenue],
    0
)
```
