# Power BI DAX Measures & Data Model Notes

## Star Schema Overview
- **Fact Table:** `ecommerce_cleaned` (`order_id`, `order_date`, `ship_date`, `customer_id`, `product_id`, `quantity`, `discount`, `sales`, `profit`, `profit_margin_pct`, `shipping_days`)
- **Analytical Dimensions / Slicers:** `category`, `sub_category`, `region`, `segment`, `order_month`, `order_year`

## Core DAX Measures

```dax
Total Revenue = SUM(ecommerce_cleaned[sales])
```

```dax
Total Profit = SUM(ecommerce_cleaned[profit])
```

```dax
Total Orders = DISTINCTCOUNT(ecommerce_cleaned[order_id])
```

```dax
Total Quantity Sold = SUM(ecommerce_cleaned[quantity])
```

```dax
Profit Margin % =
DIVIDE(
    [Total Profit],
    [Total Revenue],
    0
)
```

```dax
Average Order Value =
DIVIDE(
    [Total Revenue],
    [Total Orders],
    0
)
```

```dax
Avg Shipping Days = AVERAGE(ecommerce_cleaned[shipping_days])
```

```dax
Profit Share % =
DIVIDE(
    [Total Profit],
    CALCULATE([Total Profit], ALL(ecommerce_cleaned[category])),
    0
)
```
