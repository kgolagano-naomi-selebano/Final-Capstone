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


## 🔍 Key findings



[docs](docs/business-questions.md)

## 🛠️ What I built

A complete analytics pipeline from raw schema design to executive-ready dashboards:

1. **Designed a star schema** optimised for analytical queries and Power BI performance.
2. **Built the database in PostgreSQL** with idempotent SQL scripts for schema, seed data, and ~50,000 generated transactions across 3 years.
3. **Ran a full data quality audit** — orphan keys, duplicates, range violations, casing, completeness — documented every issue and the resolution decision.
4. **Wrote 10 analytical SQL queries** covering revenue, product mix, customer segmentation, geographic performance, and discount impact.
5. **Built two Power BI dashboards** — an Executive Overview and a Product Performance dashboard — driven by 20+ DAX measures.
6. **Documented everything** - easy to follow through for a new analyst to pick up the project and run it end-to-end in under an hour.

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

The full dataset lives in [Data/](data) as five CSV files. It's **fully synthetic** no real customer or sales data is included, but it's been generated to look and behave like a real retail dataset, with the natural skew you'd expect (Gauteng over-indexed, December peaks, year-on-year growth, mixed payment methods).

| File | Rows | Description |
| ----------------------- | ------- | ---------------------------------------------------- |
| `dim_date.csv` | 1,096 | Calendar: 2022-01-01 to 2024-12-31 |



**Key dataset characteristics:**

- 3 years of history, weighted to show realistic year-on-year growth (2022 → 2024)
- Strong December seasonality and softer Jan/Feb periods
- Electronics is the dominant category by revenue; gift cards and accessories are a small tail
- Gauteng and Western Cape over-indexed for revenue (mirroring real South African retail patterns)
- Loyalty tier distribution skews Bronze (most customers) with a small Platinum elite

You can analyse the CSVs directly in Excel, Python, or any BI tool. The SQL scripts in [`sql/`](sql/) load these into a PostgreSQL database for the full Power BI workflow.

---

## ⚠️ Data quality issues

This dataset is not messy in the same ways real retail data is messy. Data profiling identified the number of records, columns, missing values and date ranges across the dataset. Seventeen candidate primary keys were tested and passed uniqueness and null checks. Thirteen proposed foreign-key relationships were tested, with no orphan records identified. Missing values were identified in settlement dates, employee exit dates and supplier invoice notes. These require contextual investigation rather than automatic classification as errors. The dataset provides a foundation for the subsequent financial and operational analysis. 6. Date ranges: The important operating data covers the two financial years: FY2024: 1 July 2023 – 30 June 2024. and FY2025: 1 July 2024 – 30 June 2025.

[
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
