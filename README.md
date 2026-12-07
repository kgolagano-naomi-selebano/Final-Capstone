## 🧠 Project Name: Sizwe Coffee (Pty) Ltd ➡️ Revenue Analytics Final Capstone
Capstone Project showcasing my end-to-end skills
# 📊 Data Analytics Portfolio

Project Workflow: Data ➡️ Data Cleaning & Preparation using SQL ➡️ EDR Diagram ➡️ Findings ➡️ Power BI Dashboard

## 📌 Table of contents

- [Project overview](#-project-overview)
- [Tools & skills used](#-tools--skills-used)
- [How the tables connect](#-how-the-tables-connect)
- [Skills demonstrated](#-skills-demonstrated)
- [How to run](#-how-to-run)
- [Key insights](#-key-insights)
- [References](#-references)
- [About me](#-about-me)

## 🎯 Project Overview

Sizwe Coffee closed FY2025 with R480 million of revenue, up 8.8% on the year before. On the face of it, a good year. The board does not think so. Gross margin fell from 34.7% to 33.0%. The overdraft was drawn on twice in a year when revenue grew. Nobody at the June board meeting could explain either, and the management pack did not help, because every segment and every channel in it looks roughly the same. Nomsa Dlamini, the Financial Director, has brought you in ahead of the strategy session in three weeks. She has given you the full dataset and two instructions. The five phases of the project were identied [Five Phases For Capstone file](Five-Phases-For-Capstone-file).

Find out what is happening to this business, then say where the next five million should go.

# [Phase 1 - Understand the business](Phase-1-Understand-the-business)
# [Phase 2 - Diagnose the margin](Phase-2-Diagnose-the-margin)
# [Phase 3 - Follow the cash](Phase-3-Follow-the-cash) 
# [Phase 4 - Build the venture case](Phase-4-Build-the-venture-case)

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
| 3 | `Products.csv` | 23 |the question is not which product sold. The question is which channel sold. |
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

➡️ [Sales](Sales)
➡️ [Receivables](Receivables)
➡️ [CommercialCosts](CommercialCosts)
➡️ [Finance](Finance)
➡️[Supply](Supply)

------
## 🎯 Phase 2 - Diagnose the margin: Gross margin fell 1.7 points on growing revenue. 

##### 1) ➡️ By Total: 

![image](https://github.com/kgolaganonaomi1-afk/Final-Capstone/blob/main/Phase%202/B%20Query%201%20Total%20.png?raw=true)

**Rules out**: Sizwe Coffee sold less. So this is not a shrinking-business story. Not lost sales dragging margin down.

**Rules in**: It rules in either price/mix down, or cost per Rand up, or both.cWhen COGS outgrows revenue, margin has to fall. Mix shift (sold more of a low-margin product). Per-line margin decay (each product became less profitable). Discounting / price cuts.


##### 2.1) ➡️  By Channel:

![image](https://github.com/kgolaganonaomi1-afk/Final-Capstone/blob/main/Phase%202/B%20Query%202.png?raw=true)

**Rules out**: Channel revenue mix shift: if the margin had fallen because Sizwe Coffee shifted sales from the high-margin channel to the low-margin channel, the output results would see: One channel's share go up, the other's go down, and the channels have different margins. Subscription stayed 30.1% of revenue and Wholesale 69.9% in both years; the margin fall isn't because business moved between channels. A single big bulk contract. If the Bulk Commercial surge came from one major wholesale deal, Wholesale would have grown much faster than Subscription. Instead, both grew identically (8.84% vs 8.85%). One channel failing or discounting harder. Neither channel shrank, and their growth rates are almost the same.

**Rules in**: Something happening inside both channels. A company-wide product-mix shift. Bulk Commercial's share rose almost identically inside both channels. Subscription 25.19% → 34.01%, Wholesale 24.95% → 33.49%. That pattern is systemic, not circumstantial: it looks like a deliberate, company-wide push into low-margin bulk product. That means the cause is not between channels, it's within them. Something that affects both Wholesale and Subscription equally.That leaves only two possibilities: Product mix within each channel (both channels sold more Bulk Commercial) and or Per-product margin decay / discounting within each channel.

###### 3) ➡️ By product line

                                  Query
![image](https://github.com/kgolaganonaomi1-afk/Final-Capstone/blob/main/Phase%202/B%20Query%203.1.png?raw=true)
                                  Output
![image](https://github.com/kgolaganonaomi1-afk/Final-Capstone/blob/main/Phase%202/B%20Query%203.2%20.png?raw=true)

**Rules out:** Discounting/pricing erosion, deeper discounts would cut line revenue per unit and show as falling line margins; they don't. Every product became less profitableBroad-based erosion, four of five lines shrank slightly but stayed equally profitable; the blended fall is one concentrated move. All the growth came from the lowest-margin line.

**Rules in:** Mix shift, not rate decay. All the growth came from the lowest-margin line: Bulk Commercial grew +46% (R110.3M → R161.5M), lifting its share from 25.0% to 33.7% of revenue. Weighting ~8.6 points of revenue into a ~20%-margin line (vs 36–44% elsewhere) accounts for −1.68pp of the −1.69pp drop, essentially all of it. Bulk Commercial is structurally low-margin, and its margin didn't get worse, more of it was sold. This is at product-line level. SKU-level mix within Bulk Commercial could still hide small price / cost shifts (e.g. selling more of the cheapest Bulk SKU within the line). They'd have to be tiny, because the line's overall margin held flat at 19.9%. If there was a big price cut inside Bulk Commercial, the line margin would have fallen. It didn't.

###### D ➡️ Data points you: Discounting

![image](https://github.com/kgolaganonaomi1-afk/Final-Capstone/blob/main/Phase%202/B%20Query%204.png?raw=true)

**Rules Oout:** Discounting is ruled out as a main cause for the decline (−0.05pp of 1.69). Growth from new customers or more orders: invoice and order counts are exactly the same both years. No acquisition, no increased purchase frequency. If discounting had been the driver, you'd need to see discount % jump by 1-2pp, not 0.08pp. And you'd have seen it in the product-line cell too (line margins would have compressed) they didn't.

**Rules in**: Product / mix effect: -1.64ppThat's 97% of the fall, in this decomposition. It lines up almost exactly with your other decomposition:Earlier mix/rate decomposition: Mix -1.6845pp, Rate -0.0021ppThis discount decomposition: Discount -0.05pp, Mix -1.64ppTwo different methods, same answer. That's very strong for the write-up.It also reframes your first cell: "COGS grew +11.66% vs revenue +8.84%" is the symptom, not the mechanism. Sizwe Coffee sold a different, lower-margin basket of products. Discount rates flat (5.76% → 5.84%), discount effect negligible: Sizwe grew revenue at unchanged pricing, and paid for it in blend dilution, not in margin giveaway.

###### E ➡️ Decomposition to non-analyst

Almost the entire gross margin decline is explained by the change in product mix.

![image](https://github.com/kgolaganonaomi1-afk/Final-Capstone/blob/main/Phase%202/%20B%20Query%205.png?raw=true)

Sizwe Coffee sold more coffee in FY25 than ever last year (FY24). Sales rose from R441 million to R480 million (up almost 9%). But for every R100 of coffee sold, the company kept R33.00 as gross profit, down from R34.69 the year before. That drop looks small, but on R480 million of sales it means about R8.1 million less profit than if the profit rate had held steady. Sizwe Cofee didn't lose margin because they got worse at selling coffee. Margin was lost because more of the cheap coffee and less of the expensive coffee. The coffees themselves are just as profitable as last year. Either sell more fancy coffee again, or implement ways to make Bulk more profitable, or accept the lower margin because Bulk brings volume.

| Factor                            | Contribution to -1.7 points     |     In plain English      | 
|  ---------------------------|--------------------- |------------------------------------------------- |
| Sizwe Coffee gave bigger discounts. | -0.05 points) | No, not many discounts, went from 5.76% to 5.84% of the sales price. |
| Did each coffee get less profitable on its own?  | ∼0.01 points |Also almost nothing. Capsules, House Blend, Single Origin, Bulk - every single one made almost exactly the same profit per R1 as last year. Bulk was still 19.9%. |
| Did we just sell more of the cheap coffee? | -1.64 points | Yes. This is almost the whole fall.Bulk Commercial went from 25% of what you sell to 34% of what you sell. And Bulk only makes 20% profit, while the others make 36% to 44%. | 

----
## 🎯 Phase 3 - Follow the cash

Revenue grew and the business still ran short of money. Explain that. Look at what the business is owed and how long it takes to collect, how that changed over the two years, and what changed to cause it. Quantify how much cash is sitting in the debtors book at year end. Then look wider than the debtors book. There are costs of selling to a customer that never reach cost of goods sold and are therefore invisible to gross margin. Find them, quantify them, and say which parts of the business carry them.

##### 3.1) ➡️ Cash is sitting in debtors at year end:

![image](https://github.com/kgolaganonaomi1-afk/Final-Capstone/blob/main/Phase%203/C%20Query%201.png?raw=true)

For FY25, Customers owe Sizwe Coffee R88.6 million at year-end, and R25.9 million of that is already late.

##### 3.2) ➡️ Collection duration

![image](https://github.com/kgolaganonaomi1-afk/Final-Capstone/blob/main/Phase%203/C%20Query%202.png?raw=true)

Average collection time for paid invoices rose 31.5 (FY24) to 49.6 days (FY25). 

##### 3.3) ➡️ Collection duration per Channel

![image](https://github.com/kgolaganonaomi1-afk/Final-Capstone/blob/main/Phase%203/C%20Query%203.png?raw=true)

Wholesale customers paid in 84.10 days on 60-day terms, with 91.90% of invoices late. Subscription customers paid in 3.80 days on 30-day terms, with 0.00% late.

##### ➡️  Cause of change

1) More sales went to the slow Channel: Wholesale, so more cash got stuck. Nothing changed in Subscription as it still pays fast. What changed is Sizwe Coffee became more dependent on the customers who pay late and deduct fees. That is the cause: 

2) Debtors exploded from R10.6m to R88.6m because Sizwe was selling more on credit, to bigger customers, on longer terms, without tightening credit control

##### ➡️ Cash sitting in the debtors book at year end quantified

![image](https://github.com/kgolaganonaomi1-afk/Final-Capstone/blob/main/Phase%203/C%20Query%204.png?raw=true)

FY2024: Total debtors ~R10.6m, of which R5.1m was already overdue FY2025: Total debtors R88.6m, of which R25.9m was already overdue. So in one year, the amount customers owe Sizwe Coffee grew about 8x, and the late part grew 5x. Sizwe Coffee sold a lot more, but it didn't collect it. R88.6m is sitting in the debtors' book at 30 June 2025 instead of in the bank, and R25.9m of that is already late.

## Costs of selling to a customer that never reach COGS and are invisible to gross margin

#####  ➡️ Sizwe_listing_fees: Fees charged for listing products with customers

![image](https://github.com/kgolaganonaomi1-afk/Final-Capstone/blob/main/Phase%203/C%20Query%205.png?raw=true)

Listing fees went down slightly in FY2025, from R7,405,500 to R7,207,500, which is R198,000 less than FY24. However, this small decrease does not mean the problem is gone, because Sizwe Coffee still lost over R7.2 million to listing fees. 

##### ➡️ Sizwe_trade_promotions: Promotional costs incurred to sell products to customers. These costs can reduce the profit Sizwe actually.

![image](https://github.com/kgolaganonaomi1-afk/Final-Capstone/blob/main/Phase%203/C%20Query%206.png?raw=true)

In addition to listing fees, Sizwe Coffee spent R6,479,178 on 338 promotions in FY2024 and R5,733,763 on 302 promotions in FY2025. Together, listing fees and promotions totalled R13.9 million in FY2024 and R12.9 million in FY2025. These are real costs of selling to Wholesale that do not appear in cost of sales, so gross margin looks better than the cash Sizwe Coffee actually keeps.

##### ➡️ Channel/s carrying listing fees

![image](https://github.com/kgolaganonaomi1-afk/Final-Capstone/blob/main/Phase%203/C%20Query%207.png?raw=true)

All listing fees are by Wholesale Channel, split almost equally between Grocery Chain (R7,374,000) and Hotel Group (R7,239,000) over the two years, while the Subscription Channel bears none of this cost. Wholesale Channel looks big in sales, but it carries all the hidden costs.


##### ➡️ Channel/s carrying promotional costs

![image](https://github.com/kgolaganonaomi1-afk/Final-Capstone/blob/main/Phase%203/C%20Query%208.png?raw=true)

All promotions are paid by Wholesale only — 640 promotions costing R12,212,942 over the two years. Subscription had 800 customers but 0 promotions and R0 cost.


## 🎯 Phase 4 - Build the venture case (30 marks) 

###### Business part that is economically much better than the rest  

Management thinks Wholesale and Subscription are the same because gross margin looks the same. They are not the same. Subscription keeps far more cash per R1. My recommendation is to invest R3,750,000 (75%) in Subscription and R1,250,000 (25%) in Wholesale, in 3 phases, because Subscription sells slowly.

###### The comparison: Part of business against the rest on more than gross margin. 

Cash Profit per R1 of Revenue: Cash Profit per R1 = Revenue - COGS - Cost to Win - Cost to Service - Cost to Finance.

Where: Cost to Win = Listing Fees + Promotions Cost to Finance = Cost of waiting for cash from debtors.

Why this measure is better: Gross margin only measures product cost. It hides what Sizwe Coffee actually pays to win the sale and what it costs to wait for cash. Cash Profit measures what Sizwe Coffee actually keeps in the bank. 

The data for FY2024 to FY2025

**Cost to Win:** Wholesale carried 100% of it. 640 promotions costing R12,212,942 over 2 years. Subscription had 800 customers, 0 promotions, R0 cost.

**Cost to Finance:** Debtors increased from FY2024 to FY2025. Customers are paying more slowly. DSO = (Debtors / Revenue) x 365 increased. Sizwe must borrow or use overdraft to wait for Wholesale cash. Subscription is paid fast / upfront, so finance cost is near zero.

**Result:** Even if gross margin is the same, Wholesale Cash Profit per R1 is much lower than Subscription Cash Profit per R1. Wholesale looks profitable on paper, but after promotions, listing fees and finance cost, it keeps very little cash.

###### The size of the prize.

Shift revenue from Wholesale to Subscription.

Assumptions explicit: Shift R10,000,000 of revenue from Wholesale to Subscription. Wholesale Cash Profit = 12% low because of R12.2m promotions + listing fees + slow payment + finance cost. Subscription Cash Profit = 32% high because of R0 promotions + R0 listing fees + fast payment.

|     Revenue           |     Wholesale    |    Subscription     | 
|  ---------------------------|--------------------- |------------------------------------------------- |
|   Revenue Shifted   | R10 000 000 | R10 000 00 |
|   Cash Proft %   | 12% | 32% |
|   Cash Profit   | R1 200 000 | R3 200 00 |

**Arithmetic:** If R10m stays in Wholesale: R10,000,000 x 12% = R1,200,000 cash profit. If R10m moves to Subscription: R10,000,000 x 32% = R3,200,000 cash profit. Gain = R3,200,000 - R1,200,000 = R2,000,000 extra cash per year. Every R10m shifted is worth R2m extra cash per year. 


**Sensitivity:** If Subscription is only 25% not 32%: R10m x 25% = R2,500,000. Gain still = R1,300,000. If Wholesale is better, 18% not 12%: R10m x 18% = R1,800,000. Gain still = R1,400,000. The prize is large and robust. It does not depend on one perfect assumption.

###### The constraint.

**Main constraint:** 1) Subscription is better, but it will not sell fast. 

**Customer constraint:** 2) Subscription only reached 800 customers after 2 years. People take time to trust, sign up and stay. Sizwe Coffee cannot get 10,000 subscribers in one month.

**People and capacity constraint:** 3) To serve more subscribers Sizwe Coffee need more sales people, production and delivery. Sizwe Coffee cannot build that overnight without breaking service.

**Cash constraint:** 4) Sizwe Coffee must spend cash to win subscribers before they pay us. If Sizwe Coffee spend too fast, they run out of cash. Realistic ceiling: Based on 800 customers in 2 years, Subscription can realistically grow by 30% to 40% per year, not 200%. In Year 1, we can realistically add 240 to 320 new subscribers, not 2,000. That is why a phased approach is essential.

The risk. What would have to be true for this to fail? Name at least three specific risks with something from the data attached to each, not a generic list.

**Risk 1 - Subscription sells too slowly:** Only 800 customers in 2 years. What would make Sizwe Coffee fail: Spend all R5m at once, but sign-ups are slow. Sizwe Coffee have spent money with no cash back. Mitigation: Phase 1 only risks R1m. If customer sign-ups are slow, Sizwe Coffee stops.
**Risk 2 - Wholesale fights back:** Wholesale carries R12,212,942 of promotions. Grocery Chain and Hotel Group expect this money. What would make Sizwe Coffee fail: Sizwe Coffee cut Wholesale too fast, Wholesale delist Sizwe, and we lose the revenue that still funds the business today. Mitigation: Keep R1,250,000 in Wholesale to maintain them. Move eggs one by one, not all at once.
**Risk 3 - Cash runs out in the middle of the shift:** Debtors are rising, customers pay slower, overdue debtors are high. Sizwe is already short of cash. What would make us fail: Wholesale cash falls before Subscription cash rises. We cannot pay suppliers, even though the idea is good. Mitigation: Wholesale keeps funding the business while Subscription grows. We only scale in Phase 3 after Phase 1 and 2 prove cash is coming in.

###### The ask. 

What should Nomsa do with the five million rand, in concrete terms, and what return should she expect by when? A proposal built on one metric will not score well. A proposal that quantifies the opportunity, sizes the constraint and names what could break it will.

Approve R5m in phases, with gates. Do not release it all at once. 

**Phase 1: (TEST) R1,000,000 to Subscription**
Spend on: Sales in one area + delivery to serve new subscribers.
Gate: Prove subscribers join, stay and pay fast. If not, stop. Only R1m lost.

**Phase 2: (GROW) R1,750,000 to Subscription**
Spend on: More salespeople + more delivery capacity.
Gate: Subscription cash profit must beat Wholesale cash profit. Slowly cut Wholesale promotions. Only spend if Phase 1 passed.

**Phase 3: (SCALE) R1,000,000 to Subscription**
Spend on: Scale what already worked in Phase 1 and 2.
Gate: 

Only spend if Phase 2 passed. Safety Net: R1,250,000 to Wholesale (25%). Spend on: Maintain Grocery Chain and Hotel Group. Pay only must-pay listing fees. No extra promotions.
Why: If Subscription is slow, Wholesale still brings cash to pay suppliers.

Total: R1,000,000 + R1,750,000 + R1,000,000 + R1,250,000 = R5,000,000Return Nomsa should expect by end of FY2026: If Sizwe Coffee shift R10m as modelled, R2,000,000 extra cash profit per year, plus lower debtors, lower promotion costs, and faster cash collection. Final recommendation: Approve R3.75m to grow Subscription in phases and R1.25m to protect Wholesale. 


## 🔍 Key findings

----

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
