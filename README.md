# E-Commerce Sales & Performance Analysis

An end-to-end data analysis project exploring cleaned e-commerce order data (`600` orders across `168` customers and `1,626` units sold) to evaluate revenue drivers, category profitability, discount impact on profit margins, regional & segment performance, and monthly sales trends.

## Repository Contents
* `ecommerce_cleaned.csv` — Cleaned e-commerce dataset (`600` records, `18` columns) with engineered time, shipping, and margin fields.
* `analyze_ecommerce.py` — Python (`pandas`) script for executive KPIs, category Pareto share, discount tiers, regional breakdown, and monthly trends.
* `ecommerce_analysis.sql` — SQL queries using CTEs and window functions (`OVER`, `LAG`) for KPIs, Pareto analysis, discounts, regional performance, and MoM growth.
* `DAX_Measures.md` — Power BI data model notes and DAX measure definitions.
* `dashboard_preview.png` — Dashboard preview screenshot (place in root or update image path as needed).

## Key KPIs & Findings
* **Executive KPIs:** Total Revenue of `3,454,913.48`, Total Profit of `839,693.84` (`24.30%` profit margin), `600` orders, `1,626` units sold, Average Order Value of `5,758.19`, and average shipping time of `4.02` days.
* **Category Profitability (Pareto):** **Furniture** leads profit with `345,106.91` (`41.10%` share) followed by **Electronics** with `274,878.80` (`32.74%` share), together contributing `73.84%` of total profit.
* **Discount Impact:** Higher discount tiers reduce average profit margins, with discounts above `40%` turning average margin negative (`-1.19%`) compared to `31.34%` on non-discounted orders.
* **Regional & Monthly Trends:** **Cairo & Giza** leads regional revenue (`1,469,313.98` across `248` orders), while sales reach their highest monthly revenue in **December** (`385,630.88`).

## Dashboard Preview
![E-Commerce Sales Dashboard](./dashboard_preview.png)

## Portfolio
Explore more of my projects on my portfolio: [Hazem Hossam Portfolio](https://portfolio-hazemh0sam.vercel.app/)
