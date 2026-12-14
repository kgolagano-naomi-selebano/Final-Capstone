## 🧠 Project Name: Sizwe Coffee (Pty) Ltd ➡️ Revenue Analytics Final Capstone
Capstone Project showcasing my end-to-end skills


## 🎯 Project Overview

Sizwe Coffee closed FY2025 with R480 million of revenue, up 8.8% on the year before. On the face of it, a good year. The board does not think so. Gross margin fell from 34.7% to 33.0%. The overdraft was drawn on twice in a year when revenue grew. Nobody at the June board meeting could explain either, and the management pack did not help, because every segment and every channel in it looks roughly the same. Nomsa Dlamini, the Financial Director, has brought you in ahead of the strategy session in three weeks. 

![image](https://github.com/kgolagano-naomi-selebano/Final-Capstone/blob/main/present.png?raw=true)## 📌 Table of contents

- [The problem](#-the-problem)
- [Tools & skills used](#-tools--skills-used)
- [How the tables connect](#-how-the-tables-connect)
- [Skills demonstrated](#-skills-demonstrated)
- [How to run](#-how-to-run)
- [Key insights](#-key-insights)
- [References](#-references)
- [About me](#-about-me)


## 📌The problem

- Hypothesis 1: Find out what is actually happening to this business. Not what the management pack says - what the data says. 
- Hypothesis 2: Where to put the next five million rand. Proposal to the board: what Sizwe Coffee should do more of, what it is worth, and what could go wrong with it.


Nomsa Dlamini has given you the full dataset and two instructions. The five phases of the project were identified:

➡️ Phase 1 - Understand the business

➡️ Phase 2 - Diagnose the margin

➡️ Phase 3 - Follow the cash

➡️ Phase 4 - Build the venture case

➡️ Phase 5 - Present it

[docs](docs/business-questions.md)


## 🛠️ What I built

A complete analytics pipeline from raw schema design to executive-ready dashboards:

1. **Designed a star schema** optimised for analytical queries and Power BI performance.
2. **Built the database in PostgreSQL** with idempotent SQL scripts for schema, seed data, and ~50,000 generated transactions across 3 years.
3. **Ran a full data quality audit** — orphan keys, duplicates, range violations, casing, completeness — documented every issue and the resolution decision.
4. **Wrote 10 analytical SQL queries** covering revenue, product mix, customer segmentation, geographic performance, and discount impact.
5. **Built two Power BI dashboards** — an Executive Overview and a Product Performance dashboard — driven by 20+ DAX measures.
6. **Documented everything** - easy to follow through for a new analyst to pick up the project and run it end-to-end in under an hour.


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

The full dataset lives in [data/](data) as five CSV files. It's **fully synthetic** no real customer or revenuee data is included, but it's been generated to look and behave like a real retail dataset, with the natural skew you'd expect (example, Gauteng over-indexed, December peaks, year-on-year growth.).

| No | File        | Rows      | Description |
| ----|------------------- | ----------- | ---------------------------------------------------- |
| 1 | `sales_orders.csv` | 48 144 | One row per order - customer, order date, delivery date, channel, sales representative. |
| 2 | `sales_lines.csv` | 168 172 |  One row per order line - SKU, units, unit price, discount, line revenue, cost of goods. |
| 3 | `products.csv` | 23 | One row per SKU - product line, pack size, list price, unit cost. |
| 4 |`customers.csv` | 1 400 | One row per customer - name, channel, segment, province, credit limit, assigned sales,representative. |
| 5 |`ar_ledger.csv` | 48 144 |  One row per customer invoice - amount, due date, amount settled, settlement date. |
| 6 |`gl_transactions.csv` | 102 003  |    |
| 7 |`listing_fess.csv` | 1 392 | |
| 8 | `trade_promotions.csv` | 640 | Promotional support given to a customer on a SKU. |


## ⚠️ Data quality issues

This dataset is not messy in the same ways real retail data is messy. Data profiling identified the number of records, columns, missing values and date ranges across the dataset. Seventeen candidate primary keys were tested and passed uniqueness and null checks. Thirteen proposed foreign-key relationships were tested, with no orphan records identified. Missing values were identified in settlement dates, employee exit dates and supplier invoice notes. These require contextual investigation rather than automatic classification as errors. The dataset provides a foundation for the subsequent financial and operational analysis. 6. Date ranges: The important operating data covers the two financial years: FY2024: 1 July 2023 – 30 June 2024. and FY2025: 1 July 2024 – 30 June 2025.

## ⚙️ How to run this project

### Quick exploration (CSVs only)

If you just want to look at the data, the CSV files in `data/` open directly in Excel, Power BI, Python, or any SQL tool that supports CSV import. No database setup required.


## 🗂️ Data model

The database uses a classic **star schema** with one fact table and four dimensions.

![image](https://github.com/kgolagano-naomi-selebano/Final-Capstone/blob/main/01_ERD.png?raw=true)

**Why star schema?**

- Fast analytical queries (small number of joins)
- Native fit for Power BI's relationship engine
- Easy for non-technical stakeholders to read

## 🔍 Key findings

1. Revenue grew but gross margin fell from 34.7% to 33.0%. The fall is product mix, not discounting.
2. Low margin Bulk Commercial grew and took share.Phase 3 shows cash is stuck in Wholesale debtors. Debtors rose, overdue rose, and collection days rose.
3. Wholesale also carries R12.9m in listing fees and promotions that gross margin does not show.Result: Subscription keeps 32.8c per R1, Wholesale keeps 26.6c per R1.
4. Wholesale carries R12.9m in listing fees and promotions that gross margin never shows. Subscription carries R0 in listing fees and promotions.
5.  Sizwe Coffee sold more of the low margin product and less of the high margin products.

## 📊 Dashboards

### Revenue AnalysiSituation overview

Built for Nomsa Dlamini (Financial Director), Bongani Twala (National Sales Manager) and The board on the overall revenue analysis.

![images](https://github.com/kgolagano-naomi-selebano/Final-Capstone/blob/main/Five%20Phases%20For%20Capstone/Query%20Images%20Phase%203/C%20Query%208.png?raw=true)

**Designed to answer:**
- Is revenue growing year-on-year?
- Why margin fell?

### Margin

Built for understanding where the margin fell.

![images](https://github.com/kgolagano-naomi-selebano/Final-Capstone/blob/main/Margin%20fall.png?raw=true)


**Designed to answer:**
- Was discounting the reason behind the margin fall?
- Performance of the various product line?
- Did product mix the reason for the margin fall?


## Cash

Built for understand where our money is sitting.

**Designed to answer:**
- Where is our cash sittting?
- Are debtors taking long to pay

![image](https://github.com/kgolagano-naomi-selebano/Final-Capstone/blob/main/Cash.png?raw=true)

## Proposal venture

Built for Nomsa Dlamini (Financial Director), Bongani Twala (National Sales Manager) and The board on the where to invest the next R5m.

![image](https://github.com/kgolagano-naomi-selebano/Final-Capstone/blob/main/Proposal.png?raw=true)

**Designed to answer:**
- Where should the next 5m go?

## 📁 Project structure

---

sizwe coffee-revenues-analysis/
├── README.md ← You are here
├── LICENSE
├── .gitignore
│
├── data/
│ ├── CommercialCosts ← listing_fees • trade_promotions 
│ ├── Finance ← gl_transactions • chart_of_accounts • cost_centres • budget 
│ ├── Receivables ← ar_ledger
│ ├── Sales ← sales_orders • sales_lines • products • customers • reps • rep_visits 
│ ├── Supply ← ap_invoices • ap_payments • vendors • purchase_orders • stock_on_hand
│ 
├── sql/
│ ├── 01_create_schema.sql ← Tables, keys, indexes
│ ├── 02_seed_data.sql ← Small sample data
│ ├── 03_generate_data.sql ← Generate 50k sales rows
│ ├── 04_analysis_queries.sql ← Phase 2, 3, 4
│ └── 05_data_quality_checks.sql ← Automated DQ checks
│
├── powerbi/
│ ├── 05_pack_dashboard← Power BI report file
│ ├── dax_measures.md ← All DAX measures
│ 
├── images/
│ ├── erd_diagram.png ← Star schema diagram
│ ├── dashboard_executive.png ← Executive dashboard screenshot
│ └── dashboard_product.png ← Product dashboard screenshot
│
└── docs/
├── business-questions.md ← The 15 questions this project answers
├── solutions.md ← Solutions to the questions
├── data-quality.md ← All DQ issues, decisions, and impact
└── methodology.md ← How I built it, end to end


Final-Capstone/
├── README.md                    <- You are here
├── data/                        <- Sizwe CSVs
│   ├── Sales: sales_orders, sales_lines, products, customers, reps, rep_visits
│   ├── Receivables: ar_ledger
│   ├── Commercial costs: listing_fees, trade_promotions
│   ├── Finance: gl_transactions, chart_of_accounts, cost_centres, budget
│   └── Supply: ap_invoices, ap_payments, vendors, purchase_orders, stock_on_hand
├── docs/                        <- Supporting documents
├── 01_ERD.png                   <- Entity relationship diagram
├── 02_analysis.sql              <- Every query, in phase order
├── 03_analysis.ipynb.html       <- Python notebook, run
├── 04_model.xlsx                <- Venture model
├── 05_pack.html                 <- Supporting dashboard
├── 06_board_paper.pdf           <- Board paper
├── 07_presentation.pdf          <- 15-minute slides
├── 07_presentation_slides.pptx  <- Editable slides
└── Cash.png, Margin fall.png, Overall.png, Proposal.png, present.png  <- Dashboard screenshots


## 📁 Project structure


Final-Capstone/
├── README.md                          ← You are here
│
├── data/                              ← Sizwe Coffee source tables (CSV)
│   ├── CommercialCosts/               ← listing_fees, trade_promotions
│   ├── Finance/                       ← gl_transactions, chart_of_accounts, cost_centres, budget
│   ├── Receivables/                   ← ar_ledger
│   ├── Sales/                         ← sales_orders, sales_lines, products, customers, reps, rep_visits
│   └── Supply/                        ← ap_invoices, ap_payments, vendors, purchase_orders, stock_on_hand
│
├── docs/                              ← Supporting documents
│   ├── Query Images Phase 2/          ← Screenshots of Phase 2 query results
│   ├── Query Images Phase 3/          ← Screenshots of Phase 3 query results
│   ├── DAX_measures                   ← All DAX measures
│   ├── business-questions.md          ← The questions this project answers
│   └── solutions.md                   ← Solutions to the questions
│
├── 01_ERD.png                         ← Entity relationship diagram
├── 02_analysis.sql                    ← Every query, in phase order
├── 03_analysis.ipynb.html             ← Python notebook, run
├── 04_model.xlsx                      ← Venture model (assumptions on own sheet)
├── 05_pack.html                       ← Supporting dashboard
├── 06_board_paper.pdf                 ← Board paper (4 pages max)
├── 07_presentation.pdf                ← 15-minute slides
├── 07_presenation_slides.pptx         ← Editable slides
│
├── Overall.png                        ← Dashboard: control total
├── Margin fall.png                    ← Dashboard: margin diagnosis
├── Cash.png                           ← Dashboard: cash and hidden costs
├── Proposal.png                       ← Dashboard: venture case
└── present.png                        ← Presentation screenshot

nova-retail-sales-analysis/
├── README.md                          ← You are here
├── LICENSE
├── .gitignore
│
├── data/
│   ├── dim_date.csv                   ← Calendar dimension (1,096 rows)
│   ├── dim_product.csv                ← Product dimension (20 rows)
│   ├── dim_store.csv                  ← Store dimension (10 rows)
│   ├── dim_customer.csv               ← Customer dimension (5,000 rows)
│   ├── fact_sales.csv                 ← Sales fact table (~50,000 rows)
│   └── README.md                      ← Notes on the synthetic dataset
│
├── sql/
│   ├── 01_create_schema.sql           ← Tables, keys, indexes
│   ├── 02_seed_data.sql               ← Small sample data
│   ├── 03_generate_data.sql           ← Generate 50k sales rows
│   ├── 04_analysis_queries.sql        ← The 10 business queries
│   └── 05_data_quality_checks.sql     ← Automated DQ checks
│
├── powerbi/
│   ├── nova_retail_dashboard.pbix     ← Power BI report file
│   ├── dax_measures.md                ← All DAX measures documented
│   └── README.md                      ← How to open the .pbix file
│
├── images/
│   ├── erd_diagram.png                ← Star schema diagram
│   ├── dashboard_executive.png        ← Executive dashboard screenshot
│   └── dashboard_product.png          ← Product dashboard screenshot
│
└── docs/
    ├── business-questions.md          ← The 15 questions this project answers
    ├── data-dictionary.md             ← Every table and column documented
    ├── data-quality.md                ← All DQ issues, decisions, and impact
    └── methodology.md                 ← How I built it, end to end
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

  


