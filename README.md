# Final-Capstone
Capstone Project showcasing my end-to-end skills
# 📊 Data Analytics Portfolio

Project Workflow: Data ➡️ Data Cleaning & Preparation using SQL ➡️ EDR Diagram ➡️ Findings ➡️ Power BI Dashboard

---
## 🧠 Project Name: Sizwe Coffee (Pty) Ltd ➡️Revenue Analytics

---
## 🗺️ Overview

Find out what is happening to this business, then say where the next five million should go.
# [Phase 1 - Understand the business](Phase-1-Understand-the-business)
# [Phase 2 - Diagnose the margin](Phase-2-Diagnose-the-margin)
# [Phase 3 - Follow the cash](Phase-3-Follow-the-cash) 
# [Phase 4 - Build the venture case](Phase-4-Build-the-venture-case)

## 🎯 The problem

Sizwe Coffee closed FY2025 with R480 million of revenue, up 8.8% on the year before. On the face of it, a good year. The board does not think so. Gross margin fell from 34.7% to 33.0%. The overdraft was drawn on twice in a year when revenue grew. Nobody at the June board meeting could explain either, and the management pack did not help, because every segment and every channel in it looks roughly the same. Nomsa Dlamini, the Financial Director, has brought you in ahead of the strategy session in three weeks. She has given you the full dataset and two instructions. 

#### 📌 Hyphothesis Tested aimed at answering the question of what happened

- Hypothesis 1: Find out what is actually happening to this business. Not what the management pack says - what the data says. 
- Hypothesis 2: Where to put the next five million rand. Proposal to the board: what Sizwe Coffee should do more of, what it is worth, and what could go wrong with it.


## 💻 Tools & skills used

**Tools**
- Databricks (SQL)
- Power BI Desktop
- DAX
- Python for Data analytics
- GitHub

**Skills**
- SQL — CTEs, window functions, ranking
- DAX — time intelligence, ranking, customer cohort logic
- Data validation and reconciliation
- Data quality auditing and remediation
- Dashboard design
- Technical writing and documentation
  

## 📦 The dataset

Sizwe's financial year ends 30 June. FY2025 is 1 July 2024 to 30 June 2025. Control total. FY2025 revenue is R480,000,023.35. Prove it before you build anything on top of it.

| File | Description |
| ----------------------- |---------------------------------------------------- |
| `Sales .csv` | · 1) sales_orders · 2) sales_lines · 3) products · 4) customers · 5) reps · 6) rep_visits  |
| `Receivables.csv` |· 7) ar_ledger |
| `Commercial costs .csv` | · 8) listing_fees · 9) trade_promotions  |
| `Finance .csv` | · 10) gl_transactions · 11) · chart_of_accounts · 12) ·cost_centres · 13) · budget  |
| `Supply.csv` | · 14) ap_invoices · 15) ap_payments · 16) vendors · 17) purchase_orders · 18) stock_on_hand |


## 🎯 Phase 1 - Understand the business

###### 1.1 Entity relationship diagram (ERD) of the tables you intend to use. Primary keys, foreign keys, cardinality, and the grain of each table in one sentence. 


###### 1.2 Profile the data. Row counts, date ranges, missing values, and anything that does not join the way you expected. Report every integrity gap you find and say whether it is a data quality problem or a real feature of how the business works. Both exist in here. 

18 tables were profiled for row counts, date ranges, and missing values. Date coverage is 24 months, 2023-07 to 2025-06. 28 integrity checks were run. 21 are Data Quality Problems, 7 are Real Features. No rows were deleted. Data quality problems were handled by deduplication, left joins, COALESCE, and exclusion from Days-to-Pay / Terms only. Real features — 3,498 unpaid invoices, zero listing fees for Subscription, dual meaning in account 5000, and DSO / Overdue deterioration — were kept, because they are the business story."

## ⚠️ Data quality issues

This dataset is intentionally messy in the same ways real retail data is messy. Part of this project's value is showing how to **find, document, and handle** these issues before they reach a dashboard.

| Issue                                           | Affected rows | Severity |
| ----------------------------------------------- | ------------- | -------- |
|`Account 5000` has 2 meanings
  — Cost of sales + Purchases in one code)        | ~All 5000     | High     |
| Inconsistent casing in customer names           | ~150 (3%)     | Low      |


Every issue is documented in [`docs/data-quality.md`](docs/data-quality.md) with:
- The SQL query to find it
- The decision on how to handle it (fix at source / fix in pipeline / flag and live with it)
- The downstream impact


###### 1.3 State your scope. Which tables you used, which you left out, and why.

Tables used

| File | Rows | Description |
| ----------------------- | ------- | ---------------------------------------------------- |
| `gl_transactions.csv` | sales_orders · sales_lines · products · customers · reps · rep_visits  |
| `chart_of_accounts.csv` | ar_ledger |
| `cost_centres.csv` | listing_fees · trade_promotions  |
| `ar_ledger.csv` | gl_transactions · chart_of_accounts · cost_centres · budget  |
| `customers.csv` |Every till receipt issued in the period |


Left out

| No | File | Row Count | Reason: Why tables left out |
|  ---------- | ------------------|----- | ---------------------------------------------------- |
| 1 | `Sales_orders.csv` | 48,144 | ar_ledger already gives you invoiced revenue|
| 2 | `Sales_lines.csv` | 168,172 |  it is line-level detail. You need invoice-level for DSO. |
| 3 | `Products.csv` | 23 |the question is not which product sold. The question is which channel sold.
| 4 | `Reps.csv` | 18 | rep performance is not a board question in this project. Rep costs are already inside Selling Costs in the GL.|
| 5 | `rep_visits.csv` | 9,400 | a visit is activity, not cash. A rep can visit 20 times and still not get paid. Visits do not explain DSO or margin.
| 6 | `Trade_promotions.csv` | 640 | there is no allocation rule in the brief for how to split a promotion across channels or products. |
| 7 | `Budget.csv` | 792 | Brief asks what happened, not how you did against budget.|
| 8 | `Ap_invoices.csv` | 1,720 | it is payables, what you owe suppliers. The project is about receivables, what customers owe you. e|
| 9 | `Ap_payments.csv` | 1,742 | Supplier cash out, not customer cash in. It does not help you explain why debtors went from R60.3m to R88.6m. |
| 10| `Vendors.csv` | 74 | it is the supplier dimension. You do not need a supplier dimension to explain customer cash.|
| 11| `purchase_orders.csv` | 326 | purchase order is what you ordered, not what you sold. Purchases are R227.2m in FY25. True COGS is R321.6m. T |
| 11| `stock_on_hand .csv` | 1,104 | Stock movement is already inside True COGS in the GL|

## Data Files

[Sales](Sales)

[Receivables](Receivables)

[CommercialCosts](CommercialCosts)

[Finance](Finance)

[Supply](Supply)

------
## 🎯 Phase 2 - Diagnose the margin: Gross margin fell 1.7 points on growing revenue. 

##### 1) ➡️ By Total: 

![image](https://github.com/kgolaganonaomi1-afk/Final-Capstone/blob/main/Phase%202/B%20Query%201%20Total%20.png?raw=true)

**Rules out**: Sizwe Coffee sold less. 

**Rules in**: It rules in either price/mix down, or cost per Rand up, or both.


##### 2.1) ➡️  By Channel:

![image](https://github.com/kgolaganonaomi1-afk/Final-Capstone/blob/main/Phase%202/B%20Query%202.2.png?raw=true)

**Rules out**: Channel mix shift. Subscription stayed 30.1% of revenue and Wholesale 69.9% in both years, the margin fall isn't because business moved between channels. A single big bulk contract. If the Bulk Commercial surge came from one major wholesale deal, Wholesale would have grown much faster than Subscription. Instead, both grew identically (8.84% vs 8.85%). One channel failing or discounting harder. Neither channel shrank, and their growth rates are indistinguishable. Channel-level pricing moves mirrored growth suggests no channel-specific price/promotion distortion. This rules out a material shift in channel revenue mix as the primary explanation for the margin deterioration.

**Rules in**: A company-wide product-mix shift. Bulk Commercial's share rose almost identically inside both channels. Subscription 25.19% → 34.01%, Wholesale 24.95% → 33.49%. That pattern is systemic, not circumstantial: it looks like a deliberate, company-wide push into low-margin bulk product (assortment, pricing architecture, or sales incentives steering customers to bulk SKUs) rather than an accidental one-off win. The margin problem is portfolio strategy, not channel or customer luck. Both channels got more bulk-heavy at the same rate, which is why per-line margins stayed flat while the blended margin fell 1.7 points.

##### 2.2) ➡️ By Channel Dicount:

![image](https://github.com/kgolaganonaomi1-afk/Final-Capstone/blob/main/Phase%202/B%20Query%202.2.png?raw=true)

****Rules out:** Growth from new customers or more orders: invoice and order counts are exactly the same both years. No acquisition, no increased purchase frequency. Price increases as the growth driver: invoices got 8.8% bigger while containing fewer total units, and unit prices were flat. Revenue didn't grow by charging more. Volume growth in the core portfolio: non-bulk units per order declined ~4%. A separate bulk customer base — the bulk surge happened inside the same orders, same customers, same channels.
**Rules in:** Substitution within existing transactions. The same customers, in the same number of orders, swapped regular product for bulk product: bulk units per order up 47%, other units down. That's trading down inside existing relationships, not new business. Bigger invoices, lower-quality contents. Bulk units carry ~R1,338 revenue per unit (vs much lower for regular lines), so replacing regular units with bulk inflates invoice value while delivering only ~19.9% margin: which is exactly how revenue grew 8.84% while margin fell 1.69 points. In short: the entire growth-and-margin story is now closed end-to-end. Same customers, same orders, same prices; the only thing that changed is what's in the basket, and the basket shifted to low-margin bulk.


###### 3) ➡️ By product line

                                  Query
![image](https://github.com/kgolaganonaomi1-afk/Final-Capstone/blob/main/Phase%202/B%20Query%203.1.png?raw=true)
                                  Output
![image](https://github.com/kgolaganonaomi1-afk/Final-Capstone/blob/main/Phase%202/B%20Query%203.2%20.png?raw=true)

**Rules out:** Discounting/pricing erosion, deeper discounts would cut line revenue per unit and show as falling line margins; they don't. Broad-based erosion, four of five lines shrank slightly but stayed equally profitable; the blended fall is one concentrated move. All the growth came from the lowest-margin line.
**Rules in:** Mix shift, not rate decay. All the growth came from the lowest-margin line: Bulk Commercial grew +46% (R110.3M → R161.5M), lifting its share from 25.0% to 33.7% of revenue. Weighting ~8.6 points of revenue into a ~20%-margin line (vs 36–44% elsewhere) accounts for −1.68pp of the −1.69pp drop — essentially all of it.

###### D ➡️ Data points you a

**Rules out as well as what it rules in**:
Discounting/pricing erosion, deeper discounts would cut line revenue per unit and show as falling line margins. They don't road-based erosion, four of five lines shrank slightly but stayed equally profitable; the blended fall is one concentrated move. Bulk Commercial increased its share of total revenue from 25.02% in FY2024 to 33.65% in FY2025. Bulk Commercial maintained a gross margin of approximately 19.9%, substantially below the other product lines. The other product lines maintained relatively stable margins, ranging from approximately 35.8% to 44.3%. This indicates that the deterioration in overall gross margin was primarily driven by a shift towards a lower-margin product line rather than a deterioration in the profitability of individual products.




Decomposition to a non-analyst: here is the 1.7 points and each factor contributed.



----
## 🎯 Phase 3 - Follow the cash

Revenue grew and the business still ran short of money. Explain that. Look at what the business is owed and how long it takes to collect, how that changed over the two years, and what changed to cause it. Quantify how much cash is sitting in the debtors book at year end. Then look wider than the debtors book. There are costs of selling to a customer that never reach cost of goods sold and are therefore invisible to gross margin. Find them, quantify them, and say which parts of the business carry them.

##### 3.1) ➡️ Cash is sitting in debtors at year end:

                                                      2025 Debtors
![image](https://github.com/kgolaganonaomi1-afk/Final-Capstone/blob/main/Phase%203/C%20Query%201.png?raw=true)

                                                      2024 Debtors
![image](https://github.com/kgolaganonaomi1-afk/Final-Capstone/blob/main/Phase%203/C%20Query%202.png?raw=true)

The businesss is owened xxx

##### 3.2) ➡️ Collection duration:

![image](https://github.com/kgolaganonaomi1-afk/Final-Capstone/blob/main/Phase%203/C%20Query%203.png?raw=true)

![image](https://github.com/kgolaganonaomi1-afk/Final-Capstone/blob/main/Phase%203/%20C%20Query%204.png?raw=true)

The collection duration x

##### 3.3) ➡️ What changed to cause this: Payment Terms:

![image](https://github.com/kgolaganonaomi1-afk/Final-Capstone/blob/main/Phase%203/C%20Query%205.png?raw=true

![image](https://github.com/kgolaganonaomi1-afk/Final-Capstone/blob/main/Phase%203/C%20Query%206.png?raw=true)


##### 3.4) ➡️ Listing Fees:

![image](https://github.com/kgolaganonaomi1-afk/Final-Capstone/blob/main/Phase%203/%20C%20Query%207.png?raw=true)

###### R88.6M is still owed (67.4 days of sales). R25.9M of it is already overdue, almost all 1-30 days late, with R0 in 90+ days and 0 short settlements [REF 2]. It is collectable in full, but late. The late payment is Wholesale only. Wholesale pays in 84 days vs 60-day terms, 92% late. Subscription pays in 3.8 days, 0% late .Gross Margin says 33.0%. Cash Margin says 28.6%. The R21.3M gap is R16.0M Selling Costs (6220/6300/6310) + ~R5.3M Listing Fees that never reach COGS.Wholesale is doubly expensive: it is slower to pay and more expensive to sell. That is why the business grew on paper and ran short of money in the bank [REF: 3.4].



----
## 🎯 Phase 4 - Build the venture case (30 marks) 
Somewhere in this business there is a part that is economically much better than the rest, and the 
management pack cannot see it because the measure it uses makes everything look the same. Find it. Then build the case for investing in it. 
Your case must include: 

###### The comparison. Set the candidate part of the business against the rest on more than gross margin. 
Margin alone is what got Sizwe here. Think about what a rand of revenue in each part actually costs to win, to service and to finance, and construct a measure that captures it. State your measure, justify it, and show the working. 

###### The size of the prize.
What is it worth to shift revenue from one part of the business to the other? Model it. State your assumptions as explicit numbers and show the arithmetic - assumptions you cannot see are assumptions nobody can challenge. 

###### The constraint.

No opportunity is free. Work out what limits how fast this could grow - capacity, customers, cash, people, something in the data - and say what the realistic ceiling is. The risk. What would have to be true for this to fail? Name at least three specific risks with something from the data attached to each, not a generic list.

###### The ask. 

What should Nomsa do with the five million rand, in concrete terms, and what return should she expect by when? A proposal built on one metric will not score well. A proposal that quantifies the opportunity, sizes the constraint and names what could break it will.

----

## 📊 Dashboards

**Western Cape Analysis**:

<img width="747" height="467" alt="WC Dashboard" src="https://github.com/user-attachments/assets/6f3fcb2a-004d-45bb-be9c-95facd588abc" />

- 6 Store lost revenue and Transactions Count
- S010 is the highest revenue generating store in 2025 and March and April are the only months where revenue increased.

**Promo Impact Analysis**:

<img width="748" height="470" alt="Promo dashboaed" src="https://github.com/user-attachments/assets/f7cadb80-e155-45f6-86e1-eed210e72478" />

- "Buy 2 Get 1 Free on Iwisa" Promo run in April 2025 worked and revenue increased by R 7,045.44 and the average basket value rose by R 75.76. The promotion also increased Transaction count which means customers are spending more per visit during the promotional period.
- This also increased the number of units sold to 1238 and Transaction count to 1086.

**Products Analysis**:

<img width="748" height="462" alt="image" src="https://github.com/user-attachments/assets/042af4e3-5bdf-4f4d-a491-a096f6021b79" />

- Groceries is top category.
- Product name: Ladies Underwear 5-pack is the highest contributer of revenue in 2024 and 2025.
- In 2025, approximately 18k units sold.

[`PowerBi Dashboard`](https://github.com/mishsonjica-hash/Amanda-Sonjica/blob/main/Final%20project%202.pbix)

---

## 🔍 Key findings

----

1. **Revenue Decline Is Unique to Western Cape (Hypothesis 1 - Incorrect)**: The initial hypothesis that revenue dropped across all provinces was disproven. Revenue only declined in Western Cape by 5.79%, while all other provinces saw revenue increases year-over-year. This confirms that problem is within Western Cape and not shared across provinces.

2. **Transaction Count Drop Is the Primary Driver of Revenue change (Hypothesis 2 - Correct)**: The Western Cape revenue decline is directly linked to a 6.29% drop in transaction count. Customers in 2025 are buying less products than in 2024. However, it was observed that this decline is concentrated in just 6 stores (S011, S003, S012, S007, S002, and S010), with Store S010 experiencing the steepest decline at 26.13% in transactions and 25.24% in revenue.

3. **Customer Loyalty Tiers contributed in the Revenue Decline (Hypothesis 3 - Correct)**: All three loyalty tiers (Bronze, Silver, Gold) experienced transaction and revenue declines in Western Cape, making it the epicenter of customer churn. The Silver tier was hit hardest, losing 145 (14.46%) transactions and suffering a 10.46% revenue drop in Western Cape alone. Total transaction losses across all tiers in Western Cape amounted to 241 customers (90 Bronze + 145 Silver + 6 Gold). While Western Cape generates higher revenue and transactions counts, in comparison to other provinces, it had the highest revenue drop between 2024 and 2025

4. **Average Transaction Value Shows Mixed Impact**: While several Western Cape stores (S002, S007, S011, S012, S009, S005) saw a decline in average transaction spend - suggesting customers are buying cheaper products or spending less per visit - this was not the case for all stores. For example, Store S003 experienced a 10.66% revenue decline despite a 12.25% increase in average transaction value. This shows that average transaction value alone does not fully influence the revenue change; the drop in transaction volume remains the dominant factor.

5. **Promo Discount Analysis – "Buy 2 Get 1 Free on Iwisa" Was Effective**: The Power Promo run in April 2025 worked and revenue increased by R 7,045.44 and the average basket value rose by R 75.76. The promotion also increased Transaction count which means customers are spending more per visit during the promotional period.

8. **Product Category Effect**: The Groceries category remains the top revenue contributor (R 495,829.88 in 2024 → R 512,113.53 in 2025), but the Apparel category showed the most revenue growth at 14.22% YOY. Within Western Cape specifically, the Beverages subcategory generates the highest revenue compared to other categories and subcategories. This highlights an opportunity to leverage high-growth categories like Apparel and strong performers like Beverages to drive recovery strategies.

The findings are indepth explained in the [`Findings.md`](https://github.com/mishsonjica-hash/Amanda-Sonjica/blob/main/Findings.md)

---

## 🔍 Recommendations and Conclusion

----

- Since the Iwisa promotion in April 2025 proved effective, I would recommend that you replicate or create more promotional campaign targeting the underperforming stores in Western Cape.
- Since Transaction count directly affects the revenue growth, I would recommend that you create a monitoring system in Western Cape that targets transactions made per month to keep track of Revenue.
- Since the issue in Western Cape only affects a select few stores, the team must drive store-level initiatives that are aimed at increasing revenue. This includes internal investigation of operational issues of the affected stores.
- Given that the customer tier with reduced revenue amount is Silver tier, I would recommend creating more promos that include points in for Silver tier with the
-
-
-
- aim to win the customers lost back.


# Nova Retail Group — Sales Analytics

End-to-end retail analytics project: ERD design → SQL data warehouse → Power BI dashboards. Built for a fictional South African retail group to track revenue, product performance, and store operations across 10 stores in 5 provinces.

![Executive Dashboard](images/dashboard_executive.png)

---

## 📌 Table of contents

- [The problem](#-the-problem)
- [What I built](#-what-i-built)
- [Tools & skills used](#-tools--skills-used)
- [The dataset](#-the-dataset)
- [Data quality issues](#-data-quality-issues)
- [How to run this project](#-how-to-run-this-project)
- [Project structure](#-project-structure)
- [Data model](#-data-model)
- [Dashboards](#-dashboards)
- [Key findings](#-key-findings)
- [What I learned](#-what-i-learned)
- [References](#-references)
- [About me](#-about-me)

---

## 🎯 The problem

Nova Retail Group is a fictional South African retail business with 10 stores across Gauteng, Western Cape, KwaZulu-Natal, Eastern Cape, and the Free State. The leadership team had three problems:

1. **No single source of truth.** Sales data lived in different systems — point-of-sale, customer loyalty, and finance — and no one trusted the numbers when they were combined.
2. **No view across stores.** Each store manager could see their own performance, but no one at HQ could compare a flagship store in Sandton to an express store in Bloemfontein.
3. **No product insight.** They knew which products sold a lot of units, but not which categories drove the most revenue or where category performance differed by region.

The leadership team wanted a clean data model, repeatable SQL, and a self-service Power BI dashboard that would let them answer the [15 business questions](docs/business-questions.md) we identified up front.

---

## 🛠️ What I built

A complete analytics pipeline from raw schema design to executive-ready dashboards:

1. **Designed a star schema** with one fact table and four dimensions, optimised for analytical queries and Power BI performance.
2. **Built the database in PostgreSQL** with idempotent SQL scripts for schema, seed data, and ~50,000 generated transactions across 3 years.
3. **Ran a full data quality audit** — orphan keys, duplicates, range violations, casing, completeness — documented every issue and the resolution decision.
4. **Wrote 10 analytical SQL queries** covering revenue, product mix, customer segmentation, geographic performance, and discount impact.
5. **Built two Power BI dashboards** — an Executive Overview and a Product Performance dashboard — driven by 20+ DAX measures.
6. **Documented everything** so a new analyst could pick up the project and run it end-to-end in under an hour.

---

## 💻 Tools & skills used

**Tools**
- PostgreSQL 15 (could be ported to SQL Server or MySQL with minor changes)
- Power BI Desktop
- DAX
- VS Code with the SQLTools extension
- Git and GitHub

**Skills**
- Dimensional modelling (star schema design)
- SQL — CTEs, window functions, ranking, time intelligence
- DAX — time intelligence, ranking, customer cohort logic
- Data validation and reconciliation
- Data quality auditing and remediation
- Dashboard design — KPI hierarchy, audience-led layout, colour discipline
- Technical writing and documentation

---

## 📦 The dataset

The full dataset lives in [`data/`](data/) as five CSV files. It's **fully synthetic** — no real customer or sales data is included — but it's been generated to look and behave like a real retail dataset, with the natural skew you'd expect (Gauteng over-indexed, December peaks, year-on-year growth, mixed payment methods).

| File | Rows | Description |
| ----------------------- | ------- | ---------------------------------------------------- |
| `dim_date.csv` | 1,096 | Calendar: 2022-01-01 to 2024-12-31 |
| `dim_product.csv` | 20 | Products across Electronics, Apparel, Home, Beauty |
| `dim_store.csv` | 10 | Stores across 5 South African provinces |
| `dim_customer.csv` | 5,000 | Customers with loyalty tiers and demographics |
| `fact_sales.csv` | 50,000+ | Transactional sales at line-item grain |

**Key dataset characteristics:**

- 3 years of history, weighted to show realistic year-on-year growth (2022 → 2024)
- Strong December seasonality and softer Jan/Feb periods
- Electronics is the dominant category by revenue; gift cards and accessories are a small tail
- Gauteng and Western Cape over-indexed for revenue (mirroring real South African retail patterns)
- Loyalty tier distribution skews Bronze (most customers) with a small Platinum elite

You can analyse the CSVs directly in Excel, Python, or any BI tool. The SQL scripts in [`sql/`](sql/) load these into a PostgreSQL database for the full Power BI workflow.

---

## ⚠️ Data quality issues

This dataset is intentionally messy in the same ways real retail data is messy. Part of this project's value is showing how to **find, document, and handle** these issues before they reach a dashboard.

| Issue | Affected rows | Severity |
| ----------------------------------------------- | ------------- | -------- |
| Orphan `customer_key` in `fact_sales` | ~12 | Medium |
| Duplicate `sale_id` rows | ~8 | High |
| Negative `quantity` (returns mixed into sales) | ~25 | Medium |
| `discount_pct` outside the 0-100 range | ~5 | High |
| Missing `email` in `dim_customer` | ~250 (5%) | Low |
| Inconsistent casing in customer names | ~150 (3%) | Low |
| Leading/trailing whitespace in customer names | ~100 (2%) | Low |

Every issue is documented in [`docs/data-quality.md`](docs/data-quality.md) with:
- The SQL query to find it
- The decision on how to handle it (fix at source / fix in pipeline / flag and live with it)
- The downstream impact

The full set of automated data quality checks lives in [`sql/05_data_quality_checks.sql`](sql/05_data_quality_checks.sql) and runs before any analytical query.

---

## ⚙️ How to run this project

### Option 1 — Quick exploration (CSVs only)

If you just want to look at the data, the CSV files in `data/` open directly in Excel, Power BI, Python, or any SQL tool that supports CSV import. No database setup required.

### Option 2 — Full PostgreSQL workflow

**Prerequisites**
- [PostgreSQL 13+](https://www.postgresql.org/download/) installed locally or accessible
- [Power BI Desktop](https://powerbi.microsoft.com/desktop/) (Windows only, free)
- A SQL client (DBeaver, pgAdmin, or `psql` from the terminal)

**Step 1 — Set up the database**

```bash
# Create a new database
createdb nova_retail

# Connect to it
psql nova_retail
```

Then, from inside `psql`, run the SQL files in order:

```sql
\i sql/01_create_schema.sql -- creates tables and indexes
\i sql/02_seed_data.sql -- inserts a small sample dataset
\i sql/03_generate_data.sql -- generates ~50,000 sales rows
\i sql/05_data_quality_checks.sql -- run this BEFORE the analysis
\i sql/04_analysis_queries.sql -- the 10 business queries
```

Alternatively, use `\COPY` to load the CSVs in `data/` directly into the tables created by `01_create_schema.sql`.

**Step 2 — Open the Power BI report**

1. Open `powerbi/nova_retail_dashboard.pbix` in Power BI Desktop.
2. When prompted, point the connection at your local `nova_retail` database.
3. Click **Refresh**.

> **Note on the .pbix file:** if you're viewing this on GitHub, the `.pbix` file is binary and won't render. Download it and open it in Power BI Desktop. The screenshots in this README show the dashboards as they appear when opened.

---

## 📁 Project structure

```
nova-retail-sales-analysis/
├── README.md ← You are here
├── LICENSE
├── .gitignore
│
├── data/
│ ├── dim_date.csv ← Calendar dimension (1,096 rows)
│ ├── dim_product.csv ← Product dimension (20 rows)
│ ├── dim_store.csv ← Store dimension (10 rows)
│ ├── dim_customer.csv ← Customer dimension (5,000 rows)
│ ├── fact_sales.csv ← Sales fact table (~50,000 rows)
│ └── README.md ← Notes on the synthetic dataset
│
├── sql/
│ ├── 01_create_schema.sql ← Tables, keys, indexes
│ ├── 02_seed_data.sql ← Small sample data
│ ├── 03_generate_data.sql ← Generate 50k sales rows
│ ├── 04_analysis_queries.sql ← The 10 business queries
│ └── 05_data_quality_checks.sql ← Automated DQ checks
│
├── powerbi/
│ ├── nova_retail_dashboard.pbix ← Power BI report file
│ ├── dax_measures.md ← All DAX measures documented
│ └── README.md ← How to open the .pbix file
│
├── images/
│ ├── erd_diagram.png ← Star schema diagram
│ ├── dashboard_executive.png ← Executive dashboard screenshot
│ └── dashboard_product.png ← Product dashboard screenshot
│
└── docs/
├── business-questions.md ← The 15 questions this project answers
├── data-dictionary.md ← Every table and column documented
├── data-quality.md ← All DQ issues, decisions, and impact
└── methodology.md ← How I built it, end to end
```

---

## 🗂️ Data model

The database uses a classic **star schema** with one fact table and four dimensions.

![ERD Diagram](images/erd_diagram.png)

**Why star schema?**

- Fast analytical queries (small number of joins)
- Native fit for Power BI's relationship engine
- Easy for non-technical stakeholders to read

**Grain of fact_sales:** one row per product line item per sale. This grain supports basket analysis, product mix, and per-line discount tracking.

Full details in [`docs/data-dictionary.md`](docs/data-dictionary.md).

---

## 📊 Dashboards

### Executive Sales Overview

Built for the CFO and CEO. Top-line KPIs, monthly trend, and breakdowns by province and category.

![Executive Dashboard](images/dashboard_executive.png)

**Designed to answer:**
- Are we growing year-on-year?
- Which provinces drive revenue, and which are underperforming?
- What does our category mix look like?

### Product Performance Dashboard

Built for buying and merchandising. Top products, category Pareto, and a category × province heatmap.

![Product Dashboard](images/dashboard_product.png)

**Designed to answer:**
- Which products drive the most revenue, and what's their unit volume?
- Does the Pareto principle (80/20) apply to our category mix?
- Where are the geographic gaps and opportunities by category?

---

## 🔍 Key findings

1. **Revenue grew 8.8% to R480.0m in FY25, but Gross Profit grew only 3.6% to R158.4m.**
2. **Gross Margin compressed 1.69 pts: 34.69% → 33.00%.** Driven entirely by bean cost, not discounting or mix. Mix 0.0 pts, Discounting 0.0 pts, Bean cost -1.69 pts.
3. **Debtors grew 47.0% to R88.6m.** DSO rose 17.5 days — 49.9 → 67.4 days. Overdue 8.5% → 29.2%.Wholesale pays in 84.1 days, 91.9% late. 
4. **Subscription pays in 3.8 days, 0% late.** Every segment shows the same gap.Selling costs fell 3.53% → 3.33% of revenue.
5. Collections did not fail — the business mix is the problem.Net Cash Margin: Wholesale 26.71% vs Subscription 30.02% — gap 3.31 pts.
6. **Same gross margin, different cash.** Venture case (pilot): Invest R2.0m to grow Subscription by R12m = R0.40m/yr recurring + R2.64m cash released = R3.04m Year 1, Net +R1.04m. Full ceiling R5.0m, not R5.0m upfront.

---

## 📚 What I learned

- **Star schemas earn their reputation.** Once the model was right, the SQL queries practically wrote themselves and Power BI performance was excellent out of the box.
- **The grain decision matters more than the column list.** Picking line-item grain over transaction grain doubled the row count but unlocked basket analysis, product mix, and discount tracking — none of which would have been possible at the higher grain.
- **Validate before you visualise.** I built a small set of DQ queries (orphan keys, duplicates, range checks) before touching Power BI. They caught data issues that would have been invisible in the dashboards.
- **Document the data quality decisions, not just the data quality issues.** The issues themselves are easy to find; the value is in the *decision* you made about each one.
- **Documentation is part of the deliverable, not an afterthought.** Writing the methodology document while building it kept my decisions honest — and makes the project portable to the next analyst.

Things I'd improve next time are listed in the closing section of [`docs/methodology.md`](docs/methodology.md).

---

## 📬 References

Resources and references used while building this project:

- Kimball, Ralph. *The Data Warehouse Toolkit, 3rd Edition*. Wiley, 2013. (Star schema design and dimensional modelling.)
- Microsoft Learn: [DAX function reference](https://learn.microsoft.com/dax/)
- Microsoft Learn: [Power BI guidance and best practices](https://learn.microsoft.com/power-bi/guidance/)
- PostgreSQL Documentation: [Window functions](https://www.postgresql.org/docs/current/tutorial-window.html)
- SQLBI articles by Marco Russo and Alberto Ferrari — particularly their patterns on time intelligence and ranking measures
- Storytelling with Data, Cole Nussbaumer Knaflic — for dashboard layout and colour discipline

The Nova Retail Group dataset is fictional. All customer, sales, and store data was synthetically generated for this project. No real personal data is included.
---

## 👤 About me

I'm a data analyst building portfolio projects in SQL, Power BI and Python.

- 🌐 Portfolio: https://github.com/kgolaganonaomi1-afk
- 💼 LinkedIn: https://www.linkedin.com/in/kgolagano-naomi-selebano/
- 📧 Email: kgolaganonaomi1gmail.com

If you found this project useful, give it a ⭐ on GitHub.

---

*Built as part of the Witle Academy Data Analytics Programme.*

---
