## 🎯 Phase 1 - Understand the business

###### 1.1 Entity relationship diagram (ERD) of the tables you intend to use. Primary keys, foreign keys, cardinality, and the grain of each table in one sentence. 

![image](https://github.com/kgolagano-naomi-selebano/Final-Capstone/blob/main/01_ERD.png?raw=true)


###### 1.2 Profile the data. Row counts, date ranges, missing values, and anything that does not join the way you expected. Report every integrity gap you find and say whether it is a data quality problem or a real feature of how the business works. Both exist in here. 

The Sizwe Coffee dataset contains 18 CSV tables covering Commercial-Costs, Finance, Receivable, Sales, and Supply. Data profiling identified the number of records, columns, missing values and date ranges across the dataset. Candidate primary keys were tested and passed uniqueness and null checks. Foreign-key relationships were tested, with no orphan records identified. Missing NULL values were identified in settlement dates, employee exit dates and supplier invoice notes. These require contextual investigation rather than automatic classification as errors. The dataset provides a foundation for the subsequent financial and operational analysis. 18 tables were profiled for row counts, date ranges, and missing values. No rows were deleted. Data quality problems were handled by deduplication, left joins and COALESCE. 


###### 1.3 State your scope. Which tables you used, which you left out, and why.

Tables used

| No | File        | Rows      | Description |
| ----|------------------- | ----------- | ---------------------------------------------------- |
| 1 | `sales_orders.csv` | 48 144 | One row per order - customer, order date, delivery date, channel, sales representative. |
| 2 | `sales_lines.csv` | 168 172 |  One row per order line - SKU, units, unit price, discount, line revenue, cost of goods. |
| 3 | `products.csv` | 23 | One row per SKU - product line, pack size, list price, unit cost. |
| 4 |`customers.csv` | 1 400 | One row per customer - name, channel, segment, province, credit limit, assigned sales,representative. |
| 5 |`ar_ledger.csv` | 48 144 |  One row per customer invoice - amount, due date, amount settled, settlement date. |
| 6 |`gl_transactions.csv` | 102 003  | One row per journal line.   |
| 7 |`listing_fess.csv` | 1 392 | One row per customer, SKU and month. |
| 8 | `trade_promotions.csv` | 640 | Promotional support given to a customer on a SKU. |


Left out

| No | File | Row Count | Reason: Why tables left out |
|  -------- | ------------------|----- | ---------------------------------------------------- |
| 1 | `reps.csv` | 18 | About who sold, not why margin fell or where cash is. Would be needed if the proposal was “fix rep performance” it isn’t. Noted as a follow-up check.|
| 2 | `rep_visits.csv` | 9,400 |About who sold, not why margin fell or where cash is. Would be needed if the proposal was “fix rep performance” it isn’t. Noted as a follow-up check. |
| 3 |`chart_of_accounts.csv` | | GL detail beyond revenue control total. Budget is a plan, not actuals. Not needed to diagnose margin/cash. |
| 4 | `cost_centres.csv` | 792 | GL detail beyond revenue control total. Budget is a plan, not actuals. Not needed to diagnose margin/cash. |
| 5 |`budget.csv` | | GL detail beyond revenue control total. Budget is a plan, not actuals. Not needed to diagnose margin/cash. |
| 6 | `ap_invoices.csv` | 1,720 | Supply side — what Sizwe owes suppliers / holds in stock. Relevant to cash in a wider sense, but the overdraft story in this capstone is driven by debtors (what customers owe Sizwe), not creditors. |
| 7 | `ap_payments.csv` | 1,742 |Supply side — what Sizwe owes suppliers / holds in stock. Relevant to cash in a wider sense, but the overdraft story in this capstone is driven by debtors (what customers owe Sizwe), not creditors. |
| 8 | `vendors.csv` | 74 |Supply side — what Sizwe owes suppliers / holds in stock. Relevant to cash in a wider sense, but the overdraft story in this capstone is driven by debtors (what customers owe Sizwe), not creditors.  |
| 9 | `purchase_orders.csv` | 326 | Supply side — what Sizwe owes suppliers / holds in stock. Relevant to cash in a wider sense, but the overdraft story in this capstone is driven by debtors (what customers owe Sizwe), not creditors. |
| 10 | `stock_on_hand .csv` | 1,104 | Supply side: what Sizwe owes suppliers / holds in stock. Relevant to cash in a wider sense, but the overdraft story in this capstone is driven by debtors (what customers owe Sizwe), not creditors. |

## Data Files

➡️ [Sales](Sales)

➡️ [Receivables](Receivables)

➡️ [CommercialCosts](CommercialCosts)

➡️ [Finance](Finance)

➡️[Supply](Supply)

------
## 🎯 Phase 2 - Diagnose the margin: Gross margin fell 1.7 points on growing revenue. 

##### 1) ➡️ By Total: 

![image](https://github.com/kgolagano-naomi-selebano/Final-Capstone/blob/main/Five%20Phases%20For%20Capstone/Query%20Images%20Phase%202/B%20Query%201%20Total%20.png?raw=true)

**Rules out**: Sizwe Coffee sold less. So this is not a shrinking-business story. Not lost sales dragging margin down.

**Rules in**: It rules in either price/mix down, or cost per Rand up, or both.cWhen COGS outgrows revenue, margin has to fall. Mix shift (sold more of a low-margin product). Per-line margin decay (each product became less profitable). Discounting / price cuts.


##### 2.1) ➡️  By Channel:

![image](https://github.com/kgolagano-naomi-selebano/Final-Capstone/blob/main/Five%20Phases%20For%20Capstone/Query%20Images%20Phase%202/B%20Query%202.png?raw=true)

**Rules out**: Channel revenue mix shift: if the margin had fallen because Sizwe Coffee shifted sales from the high-margin channel to the low-margin channel, the output results would see: One channel's share go up, the other's go down, and the channels have different margins. Subscription stayed 30.1% of revenue and Wholesale 69.9% in both years; the margin fall isn't because business moved between channels. A single big bulk contract. If the Bulk Commercial surge came from one major wholesale deal, Wholesale would have grown much faster than Subscription. Instead, both grew identically (8.84% vs 8.85%). One channel failing or discounting harder. Neither channel shrank, and their growth rates are almost the same.

**Rules in**: Something happening inside both channels. A company-wide product-mix shift. Bulk Commercial's share rose almost identically inside both channels. Subscription 25.19% → 34.01%, Wholesale 24.95% → 33.49%. That pattern is systemic, not circumstantial: it looks like a deliberate, company-wide push into low-margin bulk product. That means the cause is not between channels, it's within them. Something that affects both Wholesale and Subscription equally.That leaves only two possibilities: Product mix within each channel (both channels sold more Bulk Commercial) and or Per-product margin decay / discounting within each channel.

###### 3) ➡️ By product line

                                  Query
![image](https://github.com/kgolagano-naomi-selebano/Final-Capstone/blob/main/Five%20Phases%20For%20Capstone/Query%20Images%20Phase%202/B%20Query%203.1.png?raw=true)
                                  Output
![image](https://github.com/kgolagano-naomi-selebano/Final-Capstone/blob/main/Five%20Phases%20For%20Capstone/Query%20Images%20Phase%202/B%20Query%203.2%20.png?raw=true)

**Rules out:** Discounting/pricing erosion, deeper discounts would cut line revenue per unit and show as falling line margins; they don't. Every product became less profitableBroad-based erosion, four of five lines shrank slightly but stayed equally profitable; the blended fall is one concentrated move. All the growth came from the lowest-margin line.

**Rules in:** Mix shift, not rate decay. All the growth came from the lowest-margin line: Bulk Commercial grew +46% (R110.3M → R161.5M), lifting its share from 25.0% to 33.7% of revenue. Weighting ~8.6 points of revenue into a ~20%-margin line (vs 36–44% elsewhere) accounts for −1.68pp of the −1.69pp drop, essentially all of it. Bulk Commercial is structurally low-margin, and its margin didn't get worse, more of it was sold. This is at product-line level. SKU-level mix within Bulk Commercial could still hide small price / cost shifts (e.g. selling more of the cheapest Bulk SKU within the line). They'd have to be tiny, because the line's overall margin held flat at 19.9%. If there was a big price cut inside Bulk Commercial, the line margin would have fallen. It didn't.

###### D ➡️ Data points you: Discounting


![image](https://github.com/kgolagano-naomi-selebano/Final-Capstone/blob/main/Five%20Phases%20For%20Capstone/Query%20Images%20Phase%202/B%20Query%204.png?raw=true)

**Rules Out:** Discounting is ruled out as a main cause for the decline (−0.05pp of 1.69). Growth from new customers or more orders: invoice and order counts are exactly the same both years. No acquisition, no increased purchase frequency. If discounting had been the driver, you'd need to see discount % jump by 1-2pp, not 0.08pp. And you'd have seen it in the product-line cell too (line margins would have compressed) they didn't.

**Rules in**: Product / mix effect: -1.64ppThat's 97% of the fall, in this decomposition. It lines up almost exactly with your other decomposition:Earlier mix/rate decomposition: Mix -1.6845pp, Rate -0.0021ppThis discount decomposition: Discount -0.05pp, Mix -1.64ppTwo different methods, same answer. That's very strong for the write-up.It also reframes your first cell: "COGS grew +11.66% vs revenue +8.84%" is the symptom, not the mechanism. Sizwe Coffee sold a different, lower-margin basket of products. Discount rates flat (5.76% → 5.84%), discount effect negligible: Sizwe grew revenue at unchanged pricing, and paid for it in blend dilution, not in margin giveaway.

###### E ➡️ Decomposition to non-analyst

Almost the entire gross margin decline is explained by the change in product mix.

![image](https://github.com/kgolagano-naomi-selebano/Final-Capstone/blob/main/Five%20Phases%20For%20Capstone/Query%20Images%20Phase%202/%20B%20Query%205.png?raw=true)

Sizwe Coffee sold more coffee in FY25 than ever last year (FY24). Sales rose from R441 million to R480 million (up almost 9%). But for every R100 of coffee sold, the company kept R33.00 as gross profit, down from R34.69 the year before. That drop looks small, but on R480 million of sales it means about R8.1 million less profit than if the profit rate had held steady. Sizwe Cofee didn't lose margin because they got worse at selling coffee. Margin was lost because more of the cheap coffee and less of the expensive coffee. The coffees themselves are just as profitable as last year. Either sell more fancy coffee again, or implement ways to make Bulk more profitable, or accept the lower margin because Bulk brings volume.

| Factor                            | Contribution to -1.7 points     |     In plain English      | 
|  ---------------------------|--------------------- |------------------------------------------------- |
| Sizwe Coffee gave bigger discounts. | -0.05 points) | No, not many discounts, went from 5.76% to 5.84% of the sales price. |
| Did each coffee get less profitable on its own?  | ∼0.01 points |Also almost nothing. Capsules, House Blend, Single Origin, Bulk - every single one made almost exactly the same profit per R1 as last year. Bulk was still 19.9%. |
| Did we just sell more of the cheap coffee? | -1.64 points | Yes. This is almost the whole fall.Bulk Commercial went from 25% of what you sell to 34% of what you sell. And Bulk only makes 20% profit, while the others make 36% to 44%. | 

(02_analysis.sql)[03_analysis.sql]

(03_analysis.ipynb)[03_analysis.ipynb]

----
## 🎯 Phase 3 - Follow the cash

Revenue grew and the business still ran short of money. Explain that. Look at what the business is owed and how long it takes to collect, how that changed over the two years, and what changed to cause it. Quantify how much cash is sitting in the debtors book at year end. Then look wider than the debtors book. There are costs of selling to a customer that never reach cost of goods sold and are therefore invisible to gross margin. Find them, quantify them, and say which parts of the business carry them.

##### 3.1) ➡️ Cash is sitting in debtors at year end:

![image](https://github.com/kgolagano-naomi-selebano/Final-Capstone/blob/main/Five%20Phases%20For%20Capstone/Query%20Images%20Phase%203/C%20Query%201.png?raw=true)

For FY25, Customers owe Sizwe Coffee R88.6 million at year-end, and R25.9 million of that is already late.

##### 3.2) ➡️ Collection duration

![image](https://github.com/kgolagano-naomi-selebano/Final-Capstone/blob/main/Five%20Phases%20For%20Capstone/Query%20Images%20Phase%203/C%20Query%202.png?raw=true)

Average collection time for paid invoices rose 31.5 (FY24) to 49.6 days (FY25). 

##### 3.3) ➡️ Collection duration per Channel

![image](https://github.com/kgolagano-naomi-selebano/Final-Capstone/blob/main/Five%20Phases%20For%20Capstone/Query%20Images%20Phase%203/C%20Query%203.png?raw=true)

Wholesale customers paid in 84.10 days on 60-day terms, with 91.90% of invoices late. Subscription customers paid in 3.80 days on 30-day terms, with 0.00% late.

##### ➡️  Cause of change

1) More sales went to the slow Channel: Wholesale, so more cash got stuck. Nothing changed in Subscription as it still pays fast. What changed is Sizwe Coffee became more dependent on the customers who pay late and deduct fees. That is the cause: 

2) Debtors exploded from R10.6m to R88.6m because Sizwe was selling more on credit, to bigger customers, on longer terms, without tightening credit control

##### ➡️ Cash sitting in the debtors book at year end quantified

![image](https://github.com/kgolagano-naomi-selebano/Final-Capstone/blob/main/Five%20Phases%20For%20Capstone/Query%20Images%20Phase%203/C%20Query%204.png?raw=true)

FY2024: Total debtors ~R10.6m, of which R5.1m was already overdue FY2025: Total debtors R88.6m, of which R25.9m was already overdue. So in one year, the amount customers owe Sizwe Coffee grew about 8x, and the late part grew 5x. Sizwe Coffee sold a lot more, but it didn't collect it. R88.6m is sitting in the debtors' book at 30 June 2025 instead of in the bank, and R25.9m of that is already late.

## Costs of selling to a customer that never reach COGS and are invisible to gross margin

#####  ➡️ Sizwe_listing_fees: Fees charged for listing products with customers

![image](https://github.com/kgolagano-naomi-selebano/Final-Capstone/blob/main/Five%20Phases%20For%20Capstone/Query%20Images%20Phase%203/C%20Query%205.png?raw=true)

Listing fees went down slightly in FY2025, from R7,405,500 to R7,207,500, which is R198,000 less than FY24. However, this small decrease does not mean the problem is gone, because Sizwe Coffee still lost over R7.2 million to listing fees. 

##### ➡️ Sizwe_trade_promotions: Promotional costs incurred to sell products to customers. These costs can reduce the profit Sizwe actually.

![image](https://github.com/kgolagano-naomi-selebano/Final-Capstone/blob/main/Five%20Phases%20For%20Capstone/Query%20Images%20Phase%203/C%20Query%206.png?raw=true)

In addition to listing fees, Sizwe Coffee spent R6,479,178 on 338 promotions in FY2024 and R5,733,763 on 302 promotions in FY2025. Together, listing fees and promotions totalled R13.9 million in FY2024 and R12.9 million in FY2025. These are real costs of selling to Wholesale that do not appear in cost of sales, so gross margin looks better than the cash Sizwe Coffee actually keeps.

##### ➡️ Channel/s carrying listing fees

![image](https://github.com/kgolagano-naomi-selebano/Final-Capstone/blob/main/Five%20Phases%20For%20Capstone/Query%20Images%20Phase%203/C%20Query%207.png?raw=true)

All listing fees are by Wholesale Channel, split almost equally between Grocery Chain (R7,374,000) and Hotel Group (R7,239,000) over the two years, while the Subscription Channel bears none of this cost. Wholesale Channel looks big in sales, but it carries all the hidden costs.


##### ➡️ Channel/s carrying promotional costs

![image](https://github.com/kgolagano-naomi-selebano/Final-Capstone/blob/main/Five%20Phases%20For%20Capstone/Query%20Images%20Phase%203/C%20Query%208.png?raw=true)

All promotions are paid by Wholesale only — 640 promotions costing R12,212,942 over the two years. Subscription had 800 customers but 0 promotions and R0 cost.


[02_analysis.sql](03_analysis.sql)

[03_analysis.ipynb](03_analysis.ipynb)


## 🎯 Phase 4 - Build the venture case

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

Assumptions explicit: Shift R10 000 000 of revenue from Wholesale to Subscription. Wholesale Cash Profit = 12% low because of R12.2m promotions + listing fees + slow payment + finance cost. Subscription Cash Profit = 32% high because of R0 promotions + R0 listing fees + fast payment.

|     Revenue           |     Wholesale    |    Subscription     | 
|  ---------------------------|--------------------- |------------------------------------------------- |
|   Revenue Shifted   | R10 000 000 | R10 000 000 |
|   Cash Proft %   | 12% | 32% |
|   Cash Profit   | R1 200 000 | R3 200 000 |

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

Proposal: What should Nomsa do with the five million rand, in concrete terms, and what return should she expect by when. A proposal that quantifies the opportunity, sizes the constraint and names what could break it.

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

[Final-Capstone](Final-Capstone/04_model.xlsx)


## 🎯 Phase 5 - Present it

[[Final-Capstone]([Final-Capstone]/06_baord_paper.pdf)

[[Final-Capstone]]([Final-Capstone]/07_presentation.pdf)
