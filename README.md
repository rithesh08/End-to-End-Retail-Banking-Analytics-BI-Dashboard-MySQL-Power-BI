# End-to-End Retail Banking Analytics & BI Dashboard

## Project Overview
This project delivers an end-to-end retail banking data analytics solution, progressing from relational database architecture in **MySQL** to executive business intelligence reporting in **Power BI**. Built around a **7-table normalized schema**, the analysis executes **65+ SQL business queries** and powers an **8-page interactive Power BI dashboard** driven by **35+ custom DAX measures** to monitor loan default rates, late-payment penalties, KYC compliance, and cross-sell opportunities.

## Repository Structure

```text
retail-banking-analytics-powerbi/
├── sql/
│   └── retail_banking_analysis.sql      # 7-table relational schema (DDL) & 65+ business queries
├── screenshots/
│   ├── executive_overview.png           # Executive summary & core banking KPIs
│   ├── loan_default_analysis.png        # Loan arrears, default rates & penalty tracking
│   └── customer_kyc_crosssell.png       # Customer segmentation, KYC compliance & cross-sell insights
├── Retail_Banking_Dashboard.pbix        # Interactive 8-page Power BI report & DAX data model
└── README.md
```

## Tools & Technologies Used
* **MySQL & MySQL Workbench** — Relational schema design, primary/foreign key & `CHECK` constraints, data integrity validation, and complex SQL querying
* **Power BI Desktop** — Star/snowflake data modeling, Power Query transformations, and multi-page interactive report design
* **DAX (Data Analysis Expressions)** — 35+ custom measures for dynamic KPI tracking, time-intelligence calculations, default ratios, and penalty aggregations

## Methodology & Key Components
1. **Relational Database Architecture & SQL Analysis (`retail_banking_analysis.sql`):**
   * Designed and implemented a **7-table relational schema** enforcing referential integrity (`PRIMARY KEY`, `FOREIGN KEY`) and business rule validation (`CHECK` constraints) across customers, accounts, transactions, loans, payments, KYC records, and product holdings.
   * Authored **65+ analytical SQL queries** leveraging multi-table `JOIN`s, nested subqueries, and conditional `CASE` logic to evaluate customer segmentation, transaction velocity, loan arrears, and penalty exposure.
2. **Power BI Data Modeling & DAX (`Retail_Banking_Dashboard.pbix`):**
   * Connected the relational model into Power BI and engineered **35+ custom DAX measures** to track portfolio health, delinquency trends, KYC completion rates, and cross-sell conversion potential.
3. **8-Page Interactive Executive Dashboard:**
   * Built an 8-page interactive report enabling stakeholders to drill down into loan default risk, late-payment penalties, customer demographics, KYC compliance bottlenecks, and product cross-sell opportunities.

## Dashboard Previews
![Executive Banking Overview](retail-banking-analytics-powerbi/screenshots/executive_overview.png)

![Loan Default and Arrears Analysis](retail-banking-analytics-powerbi/screenshots/loan_default_analysis.png)

![Customer Segmentation and KYC Compliance](retail-banking-analytics-powerbi/screenshots/customer_kyc_crosssell.png)

## How to Use
1. **Database & SQL Script:** Open `sql/retail_banking_analysis.sql` in MySQL Workbench to create the 7-table database structure and execute all 65+ analytical queries.
2. **Power BI Dashboard:** Download `Retail_Banking_Dashboard.pbix` and open it in **Power BI Desktop** to explore all 8 interactive pages, slicers, and custom DAX measures.
