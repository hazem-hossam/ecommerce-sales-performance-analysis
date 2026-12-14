-- E-Commerce Sales & Performance Analysis (SQL Queries)
-- Target Table: ecommerce_cleaned

-- 1. Executive KPIs
SELECT 
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    SUM(quantity) AS total_qty_sold,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / NULLIF(SUM(sales), 0)) * 100, 2) AS profit_margin_pct,
    ROUND(SUM(sales) / NULLIF(COUNT(DISTINCT order_id), 0), 2) AS average_order_value,
    ROUND(AVG(shipping_days), 2) AS avg_shipping_days
FROM ecommerce_cleaned;

-- 2. Category Profitability & Pareto Contribution
WITH category_metrics AS (
    SELECT 
        category,
        COUNT(DISTINCT order_id) AS orders,
        SUM(quantity) AS total_qty,
        ROUND(SUM(sales), 2) AS total_revenue,
        ROUND(SUM(profit), 2) AS total_profit
    FROM ecommerce_cleaned
    GROUP BY category
)
SELECT 
    category,
    orders,
    total_qty,
    total_revenue,
    total_profit,
    ROUND((total_profit / SUM(total_profit) OVER()) * 100, 2) AS profit_share_pct,
    ROUND(SUM(total_profit) OVER(ORDER BY total_profit DESC) / SUM(total_profit) OVER() * 100, 2) AS cumulative_profit_pct
FROM category_metrics
ORDER BY total_profit DESC;

-- 3. Impact of Discount Tiers on Profit Margins
SELECT 
    CASE 
        WHEN discount = 0 THEN '0% (No Discount)'
        WHEN discount <= 0.20 THEN '1% - 20% (Low)'
        WHEN discount <= 0.40 THEN '21% - 40% (Medium)'
        ELSE '> 40% (High)'
    END AS discount_tier,
    COUNT(DISTINCT order_id) AS orders,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(profit_margin_pct), 2) AS avg_margin_pct
FROM ecommerce_cleaned
GROUP BY 1
ORDER BY avg_margin_pct DESC;

-- 4. Regional & Customer Segment Performance
SELECT 
    region,
    segment,
    COUNT(DISTINCT order_id) AS orders,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(shipping_days), 2) AS avg_shipping_days
FROM ecommerce_cleaned
GROUP BY region, segment
ORDER BY total_revenue DESC;

-- 5. Monthly Sales Trend & Month-over-Month (MoM) Growth
WITH monthly_sales AS (
    SELECT 
        order_month,
        COUNT(DISTINCT order_id) AS orders,
        ROUND(SUM(sales), 2) AS revenue,
        ROUND(SUM(profit), 2) AS profit
    FROM ecommerce_cleaned
    GROUP BY order_month
)
SELECT 
    order_month,
    orders,
    revenue,
    profit,
    LAG(revenue) OVER (ORDER BY order_month) AS prev_month_revenue,
    ROUND(((revenue - LAG(revenue) OVER (ORDER BY order_month)) / NULLIF(LAG(revenue) OVER (ORDER BY order_month), 0)) * 100, 2) AS mom_growth_pct
FROM monthly_sales
ORDER BY order_month;
