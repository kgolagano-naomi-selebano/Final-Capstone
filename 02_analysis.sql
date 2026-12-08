-- Databricks notebook source
-- MAGIC %md
-- MAGIC Witle Academy: Final Capstone

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## Phase 1: Understand the business (Data profile)

-- COMMAND ----------


--- Phase 1 - Record counts.

SELECT 'sizwe_sales_orders' AS Table_Name, COUNT(*) AS Total_Rows
FROM sizwe_sales_orders
UNION ALL
SELECT 'sizwe_sales_lines', COUNT(*)
FROM sizwe_sales_lines
UNION ALL
SELECT 'sizwe_products', COUNT(*)
FROM sizwe_products
UNION ALL
SELECT 'sizwe_customers', COUNT(*)
FROM sizwe_customers
UNION ALL
SELECT 'sizwe_ar_ledger', COUNT(*)
FROM sizwe_ar_ledger
UNION ALL
SELECT 'sizwe_listing_fees', COUNT(*)
FROM sizwe_listing_fees
UNION ALL
SELECT 'sizwe_trade_promotions', COUNT(*)
FROM sizwe_trade_promotions
UNION ALL
SELECT 'sizwe_gl_transactions', COUNT(*)
FROM sizwe_gl_transactions

-- COMMAND ----------


--- Phase 1: Duplicate sales orders.

SELECT
    order_id,
    COUNT(*) AS Number_Of_Records
FROM sizwe_sales_orders
GROUP BY order_id
HAVING COUNT(*) > 1;

-- COMMAND ----------


--- Phase: Duplicate sales line.

SELECT
    order_id,
    line_no,
    COUNT(*) AS Number_Of_Records
FROM sizwe_sales_lines
GROUP BY order_id, line_no
HAVING COUNT(*) > 1;

-- COMMAND ----------


--- Phase 1: Identify missing values.

SELECT
    COUNT(*) AS Total_Records,

    SUM(CASE
        WHEN customer_id IS NULL THEN 1
        ELSE 0
    END) AS Missing_Customer_ID,

    SUM(CASE
        WHEN order_date IS NULL THEN 1
        ELSE 0
    END) AS Missing_Order_Date,

    SUM(CASE
        WHEN rep_id IS NULL THEN 1
        ELSE 0
    END) AS Missing_Rep_ID

FROM sizwe_sales_orders;

-- COMMAND ----------


--- Phase 1: Sales order date range.

SELECT
    MIN(order_date) AS First_Order_Date,
    MAX(order_date) AS Last_Order_Date,
    COUNT(*) AS Total_Orders

FROM sizwe_sales_orders;

-- COMMAND ----------


--- Phase 1: Matching customers.

SELECT
    so.order_id,
    so.customer_id

FROM sizwe_sales_orders so

LEFT JOIN sizwe_customers c
    ON so.customer_id = c.customer_id

WHERE c.customer_id IS NULL

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## Phase 2: Diagnose the margin

-- COMMAND ----------


--- Phase 2: Total (Overall) Financial Performance.

with fy as (
  select
    case
      when period between '2023-07' and '2024-06' then 'FY24'
      when period between '2024-07' and '2025-06' then 'FY25'
    end as FY,
    sum(case when account_code in (4000, 4010) then credit - debit else 0 end) as Revenue,
    sum(case when account_code = 1210 then credit - debit else 0 end) as cogs
  from sizwe_gl_transactions
  where period between '2023-07' and '2025-06'
  group by 1
)
select
  FY,
  cast(round(revenue, 2) as decimal(18,2)) as Revenue,
  cast(round(
    (revenue - lag(revenue) over (order by fy))
    / nullif(lag(revenue) over (order by fy), 0) * 100, 2
  ) as decimal(18,2)) as Revenue_Growth_Point,
  cast(round(cogs, 2) as decimal(18,2)) as COGS,
  cast(round(revenue - cogs, 2) as decimal(18,2)) as Gross_Profit,
  cast(round(
    (revenue - cogs) / nullif(revenue, 0) * 100, 2
  ) as decimal(18,2)) as Gross_Margin_Pert,
  cast(round(
    (revenue - cogs) / nullif(revenue, 0) * 100
    - lag((revenue - cogs) / nullif(revenue, 0) * 100) over (order by fy), 2
  ) as decimal(18,2)) as Margin_Change_Point
from FY
order by 1;

-- COMMAND ----------


--- Phase 2: By Channel.

with by_fy as (
  select
    case when so.order_date < '2024-07-01' then 'FY2024' else 'FY2025' end as Financial_Year,
    so.channel,
    round(sum(sl.line_revenue), 2) as Revenue,
    round(sum(sl.cogs), 2) as COGS,
    round(sum(sl.line_revenue - sl.cogs), 2) as Gross_Profit,
    round(100.0 * sum(sl.line_revenue - sl.cogs) / nullif(sum(sl.line_revenue), 0), 2) as gross_margin
  from sizwe_sales_orders so
  inner join sizwe_sales_lines sl on so.order_id = sl.order_id
  where so.order_date >= '2023-07-01' and so.order_date < '2025-07-01'
  group by case when so.order_date < '2024-07-01' then 'FY2024' else 'FY2025' end, so.channel
)
select
  financial_year, channel, revenue, cogs, gross_profit, gross_margin,
  round(gross_margin - lag(gross_margin) over (partition by channel order by financial_year), 2) as margin_change_pp
from by_fy
order by financial_year, channel

-- COMMAND ----------


--- Phase 2: By Product line.

with by_fy as (
select case when so.order_date < '2024-07-01' then 'fy2024' else 'fy2025' end as Financial_Year,
p.product_line, round(sum(sl.line_revenue), 2) as Revenue, round(sum(sl.cogs), 2) as COGS, round(sum(sl.line_revenue - sl.cogs), 2) as Gross_Profit,
round(100.0 * sum(sl.line_revenue - sl.cogs) / nullif(sum(sl.line_revenue), 0), 2) as Gross_Margin
from sizwe_sales_orders so
inner join sizwe_sales_lines sl
on so.order_id = sl.order_id
inner join sizwe_products p
on sl.sku = p.sku
where so.order_date >= '2023-07-01'
and so.order_date < '2025-07-01'
group by 1, 2
)
select Product_Line,
round(max(case when Financial_Year = 'fy2024' then Gross_Margin end), 2) as Margin_FY2024,
round(max(case when Financial_Year = 'fy2025' then Gross_Margin end), 2) as Margin_FY2025,
round(max(case when Financial_Year = 'fy2025' then Gross_Margin end)
    - max(case when Financial_Year = 'fy2024' then Gross_Margin end), 2) as Margin_Change_pp
from by_fy
group by Product_Line
order by Margin_Change_pp

-- COMMAND ----------


--- Phase 2: Data Points to Discounting.

with per_fy as (
select case when so.order_date < '2024-07-01' then 'fy2024' else 'fy2025' end as Financial_Year, sum(sl.units * sl.unit_price) as revenue_before_discount, sum(sl.line_revenue) as revenue_after_discount, sum(sl.cogs) as cogs
from sizwe_sales_orders so
inner join sizwe_sales_lines sl on so.order_id = sl.order_id where so.order_date >= '2023-07-01' and so.order_date < '2025-07-01'
group by case when so.order_date < '2024-07-01' then 'fy2024' else 'fy2025' end
),
decomp as (
select p.*, 100.0 * (revenue_after_discount - cogs) / nullif(revenue_after_discount, 0) as margin_actual, revenue_before_discount * coalesce( lag(revenue_after_discount / revenue_before_discount) over (order by financial_year), revenue_after_discount / revenue_before_discount) as revenue_at_prev_discount,
lag(100.0 * (revenue_after_discount - cogs) / nullif(revenue_after_discount, 0)) over (order by financial_year) as prev_margin_actual
from per_fy p
)
select financial_year, round(100.0 * (revenue_before_discount - revenue_after_discount) / nullif(revenue_before_discount, 0), 2) as effective_discount_pct,
round(margin_actual, 2) as gross_margin, round(margin_actual - prev_margin_actual, 2) as margin_change_pp, round(margin_actual - (100.0 * (revenue_at_prev_discount - cogs) / nullif(revenue_at_prev_discount, 0)), 2) as discount_effect_pp, round((100.0 * (revenue_at_prev_discount - cogs) / nullif
(revenue_at_prev_discount, 0)) - prev_margin_actual, 2) as product_mix_effect_pp
from decomp
order by financial_year

-- COMMAND ----------


--- Phase 2: Decomposition to non-analyst.

WITH Product_Performance AS
(
SELECT CASE WHEN so.order_date < '2024-07-01' THEN 'FY2024' ELSE 'FY2025' END AS Financial_Year, p.product_line, SUM(sl.line_revenue) AS Revenue, SUM(sl.cogs)
AS COGS FROM sizwe_sales_orders so INNER JOIN sizwe_sales_lines sl ON so.order_id = sl.order_id INNER JOIN sizwe_products p ON sl.sku = p.sku WHERE so.order_date
>= '2023-07-01' AND so.order_date < '2025-07-01'
GROUP BY
CASE WHEN so.order_date < '2024-07-01' THEN 'FY2024' ELSE 'FY2025' END, p.product_line), Product_Margins AS
(
SELECT Financial_Year, product_line, Revenue, Revenue / SUM(Revenue) OVER (PARTITION BY Financial_Year) AS Revenue_Share, 1.0 - COGS / NULLIF(Revenue, 0) AS
Gross_Margin FROM Product_Performance
),
Comparison AS
(
SELECT a.product_line,  a.Revenue_Share AS Share_FY2024, b.Revenue_Share AS Share_FY2025, a.Gross_Margin AS Margin_FY2024, b.Gross_Margin AS Margin_FY2025
FROM Product_Margins a
INNER JOIN Product_Margins b
ON a.product_line = b.product_line WHERE a.Financial_Year = 'FY2024' AND b.Financial_Year = 'FY2025'
)
SELECT   ROUND(SUM( (Share_FY2025 - Share_FY2024) * Margin_FY2024 ) * 100, 2) AS Product_Mix_Impact_PP, ROUND(SUM( Share_FY2025 * (Margin_FY2025 - Margin_FY2024)
) * 100, 2) AS Product_Margin_Impact_PP
FROM Comparison;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## Phase 3: Follow the cash

-- COMMAND ----------


--- Phase 3: 3.1) Cash is sitting in debtors at year end.

with yearends as (
    select cast('2024-06-30' as date) as year_end, 'FY2024' as Financial_year
    union all
    select cast('2025-06-30' as date), 'FY2025'
)
select y.financial_year, round(sum( a.invoice_amount - case when a.settlement_date <= y.year_end then coalesce(a.amount_settled, 0) else 0
        end
    ), 2) as debtors_balance
from yearends y
join sizwe_ar_ledger a
    on a.invoice_date <= y.year_end
group by 1
order by y.financial_year;

-- COMMAND ----------


--- Phase 3: 3.2) Collection Duration.

select case when settlement_date >= '2023-07-01' and settlement_date <  '2024-07-01' then 'FY2024' when settlement_date >=
'2024-07-01' and settlement_date <  '2025-07-01' then 'FY2025' end as Financial_Year,
count(*) as settled_invoices, round( avg(datediff(day, invoice_date, settlement_date)), 2) as Average_Collection_Days
from sizwe_ar_ledger
where settlement_date >= '2023-07-01' and settlement_date <  '2025-07-01'
group by 1
order by financial_year;

-- COMMAND ----------


--- Phase 3: 3.3) Collection Duration per Channel.

SELECT
    c.channel,
    c.payment_terms,
    ROUND(AVG(DATEDIFF(settlement_date, invoice_date)), 2) AS avg_days_to_pay,
    ROUND(AVG(CASE WHEN settlement_date > due_date THEN 1 ELSE 0 END) * 100, 2) AS pct_late,
    COUNT(*) AS settled_invoices
FROM sizwe_ar_ledger a
JOIN sizwe_customers c ON a.customer_id = c.customer_id
WHERE settlement_date IS NOT NULL
  AND a.invoice_date BETWEEN '2024-07-01' AND '2025-06-30'
GROUP BY 1, 2
ORDER BY avg_days_to_pay DESC;

-- COMMAND ----------


--- Phase 3: Cash sitting in Debtors book.

WITH YearEnds AS (
    SELECT CAST('2024-06-30' AS date) AS year_end, 'FY2024' AS Financial_Year UNION ALL
    SELECT CAST('2025-06-30' AS date), 'FY2025'
),
Debtors AS (
SELECT y.financial_year, y.year_end, a.invoice_no, a.due_date, a.invoice_amount - CASE WHEN a.settlement_date <= y.year_end THEN COALESCE(a.amount_settled, 0)
ELSE 0  END AS Outstanding_Amount
FROM YearEnds y
JOIN sizwe_ar_ledger a ON a.invoice_date <= y.year_end
)
SELECT financial_year, ROUND(SUM(outstanding_amount), 2) AS Total_Debtors,ROUND(SUM(CASE
WHEN due_date < year_end THEN outstanding_amount ELSE 0 END), 2) AS overdue_debtors,
ROUND(SUM(CASE WHEN due_date >= year_end THEN outstanding_amount ELSE 0 END), 2) AS Not_yet_due_debtors
FROM Debtors
GROUP BY 1
ORDER BY financial_year;

-- COMMAND ----------


--- Phase 3: Costs of selling to a customer that never reach COGS and are invisible to gross margin.
--- Sizwe_listing_fees: Fees charged for listing products with customers.

SELECT
  CASE WHEN period >= '2023-07' AND period < '2024-07' THEN 'FY2024'
       WHEN period >= '2024-07' AND period < '2025-07' THEN 'FY2025' END AS Financial_Year,
  SUM(fee) AS Total_Listing_Fees
FROM sizwe_listing_fees
GROUP BY 1

-- COMMAND ----------


--- Phase 3: Costs of selling to a customer that never reach COGS and are invisible to gross margin.
--- Sizwe_trade_promotions: Promotional costs incurred to sell products to customers. These costs can reduce the profit Sizwe actually.

SELECT
    CASE
        WHEN start_date >= '2023-07-01'
         AND start_date <  '2024-07-01' THEN 'FY2024'
        WHEN start_date >= '2024-07-01'
         AND start_date <  '2025-07-01' THEN 'FY2025'
    END AS financial_year,
    COUNT(*) AS number_of_promotions,
    ROUND(SUM(cost), 2) AS total_promotion_cost
FROM sizwe_trade_promotions
WHERE start_date >= '2023-07-01'
  AND start_date <  '2025-07-01'
GROUP BY 1
ORDER BY financial_year;

-- COMMAND ----------


--- Phase 3: Channels carrying listing fess.

SELECT c.channel, c.segment, SUM(l.fee) AS total_listing_fees
FROM sizwe_listing_fees l
JOIN sizwe_customers c
    ON l.customer_id = c.customer_id
GROUP BY 1, 2
ORDER BY total_listing_fees DESC;

-- COMMAND ----------


--- Phase 3: Channel/s carrying promotional costs.

SELECT
    c.channel,
    COUNT(DISTINCT c.customer_id) AS customers,
    COUNT(t.promo_id) AS promotions,
    ROUND(COALESCE(SUM(t.cost), 0), 2) AS total_promotion_cost
FROM sizwe_customers c
LEFT JOIN sizwe_trade_promotions t
    ON c.customer_id = t.customer_id
GROUP BY 1
ORDER BY total_promotion_cost DESC;