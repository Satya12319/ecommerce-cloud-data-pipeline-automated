USE DATABASE ECOMMERCE_DB;
USE SCHEMA PUBLIC;

-- 1. Verify total ingested rows and core financial KPIs
SELECT
    COUNT(DISTINCT ORDER_ID) AS total_orders,
    ROUND(SUM(REVENUE), 2) AS total_revenue,
    ROUND(SUM(PROFIT), 2) AS total_profit,
    ROUND(SUM(REVENUE) / COUNT(DISTINCT ORDER_ID), 2) AS avg_order_value,
    ROUND((SUM(PROFIT) / SUM(REVENUE)) * 100, 2) AS profit_margin_pct
FROM ECOMMERCE_TRANSACTIONS;

-- 2. Regional revenue & profit breakdown
SELECT
    REGION,
    COUNT(ORDER_ID) AS orders,
    ROUND(SUM(REVENUE), 2) AS regional_revenue,
    ROUND(SUM(PROFIT), 2) AS regional_profit
FROM ECOMMERCE_TRANSACTIONS
GROUP BY REGION
ORDER BY regional_revenue DESC;
