# E-Commerce Sales & Performance Analysis

An end-to-end data analysis, cleaning, and executive dashboarding project evaluating revenue drivers, profitability, order volume, shipping performance, discount impact on profit margins, regional & segment distribution, and monthly sales trends (600 orders across 168 customers and 1,626 units sold).

## Repository Contents
* `ecommerce_cleaned.csv` — Cleaned dataset (600 records, 18 columns) with engineered date, shipping, and margin fields.
* `analyze_ecommerce.py` — Python (`pandas`) script for executive KPIs, category Pareto analysis, discount tiers, regional breakdown, and monthly trends.
* `ecommerce_analysis.sql` — SQL queries using CTEs and window functions (`OVER`, `LAG`) for KPIs, Pareto analysis, discounts, regional performance, and MoM growth.
* `DAX_Measures.md` — Power BI data model notes and DAX measure definitions.
* `dashboard_preview.png` — Executive dashboard screenshot.
* `README.md` — Project overview, metrics, insights, and dashboard preview.

## Key KPIs & Insights
* **Executive KPIs:** Total Revenue of 3,454,913.48 ($3.45M on the dashboard), Total Profit of 839,693.84 ($839.69K / 24.30% profit margin), 600 Total Orders (5,758.19 AOV), 1,626 Total Quantity Sold, and 4.02 Average Shipping Days.
* **Category Profitability (Pareto):** **Furniture** leads with $345.1K (41.1% profit share) followed by **Electronics** with $274.9K (32.7% profit share), reaching 73.8% cumulative profit share ahead of **Fashion & Lifestyle** ($127.0K / 15.1%) and **Office Supplies** ($92.7K / 11.0%).
* **Discount Impact on Profit Margin:** Higher discounts compress profit margins—moving from 31.3% at 0% discount ($349.7K profit) and 24.4% at 1% - 20% ($454.5K profit) down to 9.0% at 21% - 40% ($33.2K profit) and -1.2% above 40% discount ($2.3K profit).
* **Regional & Segment Distribution:** **Cairo & Giza** leads regional sales ($1.47M), followed by **Delta** ($937.7K), **Alexandria** ($632.9K), and **Upper Egypt** ($415.1K), while customer segments split across **Consumer** (55%), **Corporate** (30%), and **Home Office** (15%).

## Dashboard Preview
![E-Commerce Sales Dashboard](./dashboard_preview.png)

## Portfolio
Explore more of my projects on my portfolio: [Hazem Hossam Portfolio](https://portfolio-hazemh0sam.vercel.app/)
