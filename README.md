# E-Commerce Sales Performance Analytics

### End-to-End SQL Analytics Engineering Project

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-18.1-336791?logo=postgresql&logoColor=white)
![Python](https://img.shields.io/badge/Python-Data%20Ingestion-3776AB?logo=python&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-Advanced-4479A1)
![Pandas](https://img.shields.io/badge/Pandas-Data%20Processing-150458?logo=pandas)
![Data Quality](https://img.shields.io/badge/Data%20Quality-Conditional%20Pass-orange)
![Project](https://img.shields.io/badge/Project-Analytics%20Engineering-blue)

## 1. Project Overview

An end-to-end analytics engineering project using PostgreSQL, Python, and advanced SQL to transform raw e-commerce transaction data into actionable business insights.

The project covers data ingestion, data quality profiling, transaction classification, sales performance analysis, customer segmentation, cohort retention, SQL performance optimization, and analytical validation.

The solution processes **541,909 transaction records across 38 countries**, establishing a reusable analytical framework for reliable business reporting.

### Project Highlights

| Metric | Result |
|---|---:|
| Transaction Records | 541,909 |
| Gross Sales | £10,666,684.54 |
| Net Sales | £9,769,872.05 |
| Return Value | £896,812.49 |
| Valid Sales Orders | 19,960 |
| Identifiable Purchasing Customers | 4,338 |
| Repeat Purchase Rate | 65.58% |
| Maximum Query Time Reduction | 98.10% |
| Data Quality Tests | 16 |
| Reported Failed Tests | 0 |

---

## 2. Business Problem

Raw e-commerce transaction data contains cancellations, returns, missing customer identifiers, potential duplicate records, and non-standard transactions.

Without standardized analytical transformations and validation controls, these issues can lead to inaccurate revenue calculations, inconsistent customer metrics, and misleading business decisions.

This project addresses these challenges by developing a structured, SQL-driven analytical solution that preserves raw data, standardizes business logic, and validates analytical outputs.

---

## 3. Business Objectives

- Calculate gross sales, return value, and net sales.
- Analyze monthly revenue trends and growth rates.
- Identify high-revenue products and geographical markets.
- Evaluate customer purchasing behavior.
- Measure repeat purchase rates.
- Perform monthly customer cohort retention analysis.
- Segment customers based on historical purchase value.
- Optimize analytical SQL query performance.
- Implement reusable data quality and reconciliation checks.
- Generate actionable business recommendations.

---

## 4. Dataset

**Source:** UCI Machine Learning Repository — Online Retail Dataset

**Dataset Link:** [UCI Online Retail Dataset](https://archive.ics.uci.edu/dataset/352/online+retail)

| Dataset Attribute | Description |
|---|---|
| Total Records | 541,909 |
| Distinct Invoices | 25,900 |
| Countries | 38 |
| Start Date | December 1, 2010 |
| End Date | December 9, 2011 |
| Currency | GBP (£) |
| Source Format | Excel |
| Data Granularity | Transaction Line |
| Database | ecommerce_analytics |
| Raw Table | raw.online_retail |

### Dataset Columns

| Column | Description |
|---|---|
| InvoiceNo | Transaction invoice identifier |
| StockCode | Product identifier |
| Description | Product description |
| Quantity | Transaction quantity |
| InvoiceDate | Transaction date and time |
| UnitPrice | Price per product unit |
| CustomerID | Customer identifier |
| Country | Customer country |

---

## 5. Technology Stack

| Technology | Purpose |
|---|---|
| PostgreSQL 18.1 | Database and analytical processing |
| Advanced SQL | Business analytics and transformations |
| Python | Data ingestion |
| pandas | Dataset processing |
| SQLAlchemy | Database connectivity |
| PostgreSQL Views | Reusable analytical logic |
| B-tree Indexes | Query performance optimization |
| VS Code | Development environment |
| Git | Version control |
| GitHub | Project portfolio |
| Markdown | Technical documentation |

---

## 6. Data Architecture

```text
UCI Online Retail Dataset
            |
            v
    Python Data Ingestion
            |
            v
    PostgreSQL Raw Schema
            |
            v
     Data Quality Profiling
            |
            v
   Transaction Classification
            |
            v
    Analytical SQL Views
            |
            +-------------------------+
            |                         |
            v                         v
     Sales Analytics          Customer Analytics
            |                         |
     Product Analysis          Customer Segmentation
     Country Analysis          Cohort Retention
     Monthly Trends                   |
            |                         |
            +------------+------------+
                         |
                         v
              SQL Performance Tuning
                         |
                         v
                Data Quality Testing
                         |
                         v
              Business Case Study
```

### Architectural Principles

- Raw data preservation.
- Separation of ingestion and analytical transformations.
- Reusable SQL business logic.
- Standardized KPI definitions.
- Analytical reconciliation.
- Evidence-based query optimization.
- Reproducible project documentation.

---

## 7. Project Structure

```text
Project_01_Ecommerce_SQL_Analytics/
|
|-- data/
|   |-- raw/
|   |-- staging/
|   |-- cleaned/
|
|-- python/
|   |-- Data ingestion scripts
|
|-- sql/
|   |-- schema/
|   |-- profiling/
|   |-- analysis/
|   |-- optimization/
|   |-- validation/
|
|-- docs/
|   |-- data_dictionary.md
|   |-- kpi_dictionary.md
|
|-- reports/
|   |-- day_02_data_quality_report.md
|   |-- day_03_sales_analysis_report.md
|   |-- day_04_customer_analytics_report.md
|   |-- day_05_performance_benchmark.md
|   |-- day_06_data_validation_report.md
|   |-- final_business_case_study.md
|
|-- tests/
|-- .env.example
|-- .gitignore
|-- requirements.txt
|-- README.md
```

The structure represents the intended project organization. Raw datasets, local credentials, and virtual environments should not be committed to the repository.

---

## 8. Project Implementation

| Phase | Implementation |
|---|---|
| Day 1 | Business requirements and project setup |
| Day 2 | Data ingestion and quality profiling |
| Day 3 | Advanced SQL sales performance analysis |
| Day 4 | Customer analytics and cohort retention |
| Day 5 | SQL query optimization and benchmarking |
| Day 6 | Data validation and quality testing |
| Day 7 | Business case study and portfolio documentation |

---

## 9. Data Quality Profiling

### Source-to-Database Reconciliation

| Validation Metric | Result |
|---|---:|
| Source Records | 541,909 |
| Database Records | 541,909 |
| Record Difference | 0 |
| Reconciliation Status | PASS |

### Identified Data Quality Issues

| Quality Issue | Count |
|---|---:|
| Missing Customer IDs | 135,080 |
| Missing Product Descriptions | 1,454 |
| Negative Quantity Rows | 10,624 |
| Cancellation Invoice Rows | 10,624 |
| Negative Without Cancellation | 1,136 |
| Non-Positive Unit Prices | 2,517 |
| Potential Duplicate Groups | 4,879 |

Approximately **24.93% of transaction records contain missing customer identifiers**, limiting customer-level analytical coverage.

Potential duplicate groups were identified for business investigation rather than automatically removed.

---

## 10. Transaction Classification

A rule-based classification framework was implemented to distinguish sales, returns, and transaction exceptions.

| Transaction Condition | Classification |
|---|---|
| Positive quantity, positive unit price, non-cancellation invoice | SALE |
| Negative quantity, positive unit price, cancellation invoice | RETURN |
| Other transaction conditions | REVIEW |

### Classification Results

| Transaction Type | Records |
|---|---:|
| SALE | 530,104 |
| RETURN | 9,288 |
| REVIEW | 2,517 |
| Total | 541,909 |

**Invalid Classification Rows:** 0

Transactions classified as REVIEW are excluded from primary sales KPIs pending further investigation.

### Transaction Classification SQL

```sql
SELECT
    raw_row_id,
    invoice_no,
    stock_code,
    quantity,
    unit_price,

    quantity * unit_price AS line_amount,

    CASE
        WHEN quantity > 0
             AND unit_price > 0
             AND invoice_no NOT LIKE 'C%'
        THEN 'SALE'

        WHEN quantity < 0
             AND unit_price > 0
             AND invoice_no LIKE 'C%'
        THEN 'RETURN'

        ELSE 'REVIEW'

    END AS transaction_type

FROM raw.online_retail;
```

---

## 11. Key Business Results

### 11.1 Sales Performance

| Business KPI | Result |
|---|---:|
| Gross Sales | £10,666,684.54 |
| Return Value | £896,812.49 |
| Net Sales | £9,769,872.05 |
| Total Sales Orders | 19,960 |
| Unique Purchasing Customers | 4,338 |
| Gross Average Order Value | £534.40 |
| Return Value Ratio | 8.41% |

Classified returns accounted for approximately 8.41% of gross sales.

Revenue reconciliation produced a difference of £0.00.

### 11.2 Monthly Revenue Performance

| Metric | Result |
|---|---:|
| Highest Monthly Revenue | £1,461,756.25 |
| Lowest Monthly Revenue | £433,668.01 |
| Highest MoM Growth | 46.66% |
| Lowest MoM Growth | -70.33% |

December 2011 contains incomplete transaction coverage. Monthly growth results must therefore be interpreted using appropriate observation periods.

The specific months associated with the reported revenue extremes require further documentation.

### 11.3 Product Performance

| Metric | Result |
|---|---|
| Highest Revenue Product Label | DOTCOM POSTAGE |
| Top 10 Product Revenue | £969,068.14 |
| Top Product Contribution | 2.11% |
| Top 10 Revenue Contribution | 9.92% |

Postage-related transaction codes should be distinguished from physical merchandise before making product inventory decisions.

### 11.4 Country Performance

| Metric | Result |
|---|---|
| Highest Revenue Country | United Kingdom |
| United Kingdom Net Sales | £8,209,930.48 |
| United Kingdom Sales Orders | 18,019 |
| UK Revenue Contribution | 84.03% |
| UK Sales Order Contribution | 90.28% |
| Other Countries Net Sales | £1,559,941.57 |

The United Kingdom represents the dominant market, contributing approximately 84% of total net sales.

---

## 12. Customer Analytics

### 12.1 Customer Purchase Behavior

| Customer KPI | Result |
|---|---:|
| Identifiable Customers | 4,338 |
| Valid Customer Purchase Invoices | 18,532 |
| Repeat Customers | 2,845 |
| One-Time Customers | 1,493 |
| Repeat Purchase Rate | 65.58% |
| One-Time Customer Rate | 34.42% |
| Historical Gross Customer Purchase Value | £8,911,407.90 |
| Average Purchase Invoices per Customer | 4.27 |

Approximately 65.58% of identifiable customers completed multiple observed purchases.

The 1,493 one-time customers represent a potential audience for targeted re-engagement initiatives.

### 12.2 Customer Cohort Retention

Customers were grouped according to their first observed purchase month, and subsequent monthly purchasing activity was analyzed.

| Cohort Metric | Result |
|---|---:|
| Total Cohort Customers | 4,338 |
| Largest Cohort Size | 885 |
| Smallest Cohort Size | 41 |
| Highest Reported Month 1 Retention | 36.61% |
| Lowest Reported Month 1 Retention | 15.04% |

**Retention Formula:**

```text
Monthly Retention Rate =
Active Cohort Customers / Original Cohort Size × 100
```

The first observed purchase does not necessarily represent a customer's first-ever purchase.

### 12.3 Customer Value Segmentation

Customers were divided into four relative segments based on historical gross purchase value.

| Customer Segment | Customers |
|---|---:|
| High Value | 1,084 |
| Upper Mid Value | 1,084 |
| Lower Mid Value | 1,085 |
| Low Value | 1,085 |
| Total | 4,338 |

Customer segmentation provides a foundation for differentiated marketing and customer engagement strategies.

These segments represent historical purchase value rather than predicted customer lifetime value.

Customer counts, invoice totals, and the highest Month 1 retention rate are subject to the verification notes documented in the final business case study.

---

## 13. Advanced SQL Techniques

The project demonstrates practical implementation of:

- Common Table Expressions (CTEs).
- Window functions.
- Conditional aggregation.
- CASE expressions.
- FILTER clauses.
- ROW_NUMBER and DENSE_RANK.
- LAG and month-over-month analysis.
- NTILE-based customer segmentation.
- Date and time transformations.
- Cohort retention calculations.
- Reusable analytical views.
- Revenue reconciliation.
- Data quality testing.
- SQL query optimization.
- Execution plan analysis.

### Example: Monthly Sales Analysis

```sql
WITH monthly_sales AS (

    SELECT
        DATE_TRUNC('month', invoice_date)::DATE
            AS sales_month,

        SUM(line_amount) AS net_sales

    FROM analytics.vw_transaction_classification

    WHERE transaction_type IN ('SALE', 'RETURN')
      AND invoice_date IS NOT NULL

    GROUP BY 1

),

monthly_comparison AS (

    SELECT
        sales_month,
        net_sales,

        LAG(net_sales) OVER (
            ORDER BY sales_month
        ) AS previous_month_sales

    FROM monthly_sales

)

SELECT
    sales_month,
    net_sales,
    previous_month_sales,

    ROUND(
        (net_sales - previous_month_sales)
        / NULLIF(previous_month_sales, 0)
        * 100,
        2
    ) AS mom_growth_pct

FROM monthly_comparison

ORDER BY sales_month;
```

---

## 14. SQL Performance Optimization

Analytical queries were benchmarked before and after applying indexing and query optimization strategies.

### Benchmark Environment

| Attribute | Value |
|---|---|
| PostgreSQL Version | 18.1 |
| Operating Environment | Windows 64-bit |
| Table Records | 541,909 |
| Reported Table Size | 65 MB |
| Benchmark Date | December 5, 2026 |

### Performance Benchmark Results

| Query | Before (ms) | After (ms) | Time Reduction |
|---|---:|---:|---:|
| Customer Purchase History | 12.073 | 0.229 | 98.10% |
| Date Range Filtering | 144.307 | 17.014 | 88.21% |
| Monthly Product Revenue | 392.467 | 51.418 | 86.90% |

### Optimization Strategies

- Single-column B-tree indexes.
- Composite indexes.
- Partial indexes.
- SARGable date predicates.
- SQL query rewriting.
- EXPLAIN ANALYZE.
- Execution time comparison.
- Result reconciliation.

### Indexing Strategy

| Index | Type |
|---|---|
| online_retail_pkey | Primary Key |
| idx_online_retail_customer_id | Single Column |
| idx_online_retail_invoice_date | Single Column |
| idx_online_retail_customer_date | Composite |
| idx_online_retail_valid_sales_date | Partial |

### Example: Composite Index

```sql
CREATE INDEX IF NOT EXISTS
    idx_online_retail_customer_date

ON raw.online_retail (
    customer_id,
    invoice_date DESC
);
```

### Example: SARGable Date Filtering

Before optimization:

```sql
SELECT *
FROM raw.online_retail
WHERE DATE(invoice_date) = DATE '2011-01-10';
```

After optimization:

```sql
SELECT *
FROM raw.online_retail
WHERE invoice_date >= TIMESTAMP '2011-01-10'
  AND invoice_date < TIMESTAMP '2011-01-11';
```

All three reported queries demonstrated reduced execution times.

Date range filtering and monthly product revenue queries have individually reported PASS result validations. Customer purchase history result-equivalence verification remains outstanding.

Benchmark results represent the local testing environment and do not guarantee equivalent production performance.

---

## 15. Data Validation and Quality Testing

Reusable SQL validation checks were implemented to evaluate analytical reliability.

### Validation Coverage

- Raw table completeness.
- Raw record identifier uniqueness.
- Invoice number completeness.
- Invoice date completeness.
- Transaction classification consistency.
- Revenue reconciliation.
- Customer invoice uniqueness.
- Customer cohort uniqueness.
- Customer-month activity uniqueness.
- Cohort retention boundaries.
- Missing customer identifiers.
- Potential duplicate transactions.
- Non-positive unit prices.
- Transaction exceptions.

### Reported Final Test Results

| Test Status | Count |
|---|---:|
| Total Tests | 16 |
| Passed | 12 |
| Failed | 0 |
| Review Required | 4 |

### Analytical Validation Results

| Validation Area | Status |
|---|---|
| Source-to-Database Reconciliation | PASS |
| Transaction Classification | PASS |
| Revenue Reconciliation | PASS |
| Revenue Difference | £0.00 |
| Customer Revenue Difference | £0.00 |
| Customer Validation | PASS — Count Verification Required |
| Cohort Validation | PASS |
| Duplicate Customer-Month Rows | 0 |
| Invalid Retention Rows | 0 |

**Reported Overall Data Quality Status: CONDITIONAL PASS**

The identified quality exceptions require documented business handling and continuous monitoring.

---

## 16. Key Business Insights

### Revenue Performance

The analyzed transactions generated approximately £9.77 million in net sales after accounting for classified returns.

### Return Management

Classified returns represent 8.41% of gross sales, highlighting an opportunity to investigate avoidable return causes.

### Market Concentration

The United Kingdom contributes approximately 84.03% of net sales, demonstrating significant geographical revenue concentration.

### Customer Purchasing Behavior

Approximately 65.58% of identifiable purchasing customers completed multiple observed purchases.

### Customer Retention

Reported Month 1 retention rates range from 15.04% to 36.61%, highlighting differences in observed purchasing activity across cohorts.

### Data Quality

Approximately 24.93% of transaction records lack customer identifiers, limiting customer-level analytical coverage.

### Engineering Performance

SQL query optimization reduced reported execution times by approximately 86.90% to 98.10% across three benchmarked queries.

---

## 17. Business Recommendations

| Business Area | Recommendation |
|---|---|
| Revenue | Investigate avoidable returns and cancellation patterns |
| Customer Retention | Develop targeted re-engagement initiatives |
| Customer Segmentation | Test differentiated customer engagement strategies |
| Market Performance | Evaluate international market opportunities |
| Product Analytics | Separate merchandise and postage-related revenue |
| Data Quality | Improve customer identification processes |
| Duplicate Management | Establish business-approved deduplication rules |
| Database Performance | Retain indexes with demonstrated workload benefits |
| Analytical Reliability | Execute reusable quality checks after transformations |

These recommendations are proposed business actions rather than measured commercial outcomes.

---

## 18. Installation and Setup

### Prerequisites

- PostgreSQL.
- Python.
- Git.
- VS Code or another SQL development environment.

### Step 1 — Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/ecommerce-sales-sql-analytics.git

cd ecommerce-sales-sql-analytics
```

Replace `YOUR_USERNAME` with your GitHub username.

### Step 2 — Create a Python Virtual Environment

```powershell
python -m venv .venv

.\.venv\Scripts\Activate.ps1
```

### Step 3 — Install Dependencies

```bash
pip install -r requirements.txt
```

### Step 4 — Create the PostgreSQL Database

Connect to PostgreSQL and execute:

```sql
CREATE DATABASE ecommerce_analytics;
```

### Step 5 — Configure Environment Variables

Create a local `.env` file using `.env.example` as a template.

```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=ecommerce_analytics
DB_USER=postgres
DB_PASSWORD=your_local_password
```

Never commit database credentials or the `.env` file to GitHub.

### Step 6 — Download the Dataset

Download the dataset from:

[UCI Online Retail Dataset](https://archive.ics.uci.edu/dataset/352/online+retail)

Place the source Excel file inside:

```text
data/raw/
```

### Step 7 — Execute the Project Workflow

Execute the project scripts in dependency order:

1. Create PostgreSQL schemas and raw tables.
2. Execute the Python data ingestion script.
3. Run raw data profiling queries.
4. Create the transaction classification view.
5. Execute sales performance analysis.
6. Execute customer and cohort analysis.
7. Run query performance benchmarks.
8. Execute data validation checks.
9. Review analytical reports.

---

## 19. Project Documentation

| Document | Description |
|---|---|
| [Data Quality Profiling Report](reports/day_02_data_quality_report.md) | Initial data profiling and reconciliation |
| [Sales Performance Report](reports/day_03_sales_analysis_report.md) | Revenue, product, and country analysis |
| [Customer Analytics Report](reports/day_04_customer_analytics_report.md) | Customer behavior, segmentation, and retention |
| [Performance Benchmark Report](reports/day_05_performance_benchmark.md) | SQL optimization and execution time analysis |
| [Data Validation Report](reports/day_06_data_validation_report.md) | Analytical reconciliation and quality testing |
| [Final Business Case Study](reports/final_business_case_study.md) | Consolidated findings and recommendations |
| [Data Dictionary](docs/data_dictionary.md) | Dataset attribute definitions |
| [KPI Dictionary](docs/kpi_dictionary.md) | Standardized business metric definitions |

---

## 20. Project Limitations

- Missing customer identifiers limit customer-level analytical coverage.
- Potential duplicate groups require further business validation.
- Return transactions cannot always be linked to their original sales.
- Transaction classification is based on documented analytical assumptions.
- REVIEW transactions are excluded from primary revenue metrics.
- December 2011 contains incomplete monthly coverage.
- Historical customer purchase value does not represent predictive customer lifetime value.
- Cohort retention is limited by available observation periods.
- Revenue reconciliation confirms internal consistency rather than independent accounting accuracy.
- SQL performance benchmarks depend on the execution environment.
- Selected customer metrics and index storage measurements require additional verification.

---

## 21. Future Improvements

- Implement dimensional star schema modeling.
- Develop modular dbt transformations.
- Introduce automated data quality assertions.
- Implement incremental data loading.
- Develop Power BI dashboards.
- Introduce Apache Airflow orchestration.
- Containerize the development environment using Docker.
- Implement CI/CD workflows.
- Integrate Google BigQuery or another cloud data warehouse.
- Establish automated pipeline monitoring.
- Implement performance regression testing.

---

## 22. Skills Demonstrated

### Data Analytics

- Exploratory Data Analysis.
- Business KPI Development.
- Sales Performance Analysis.
- Customer Behavior Analysis.
- Customer Segmentation.
- Cohort Retention Analysis.
- Business Insight Communication.

### Advanced SQL

- CTEs and Window Functions.
- Analytical SQL Views.
- Conditional Aggregation.
- Ranking and Segmentation.
- Query Optimization.
- Indexing Strategies.
- Execution Plan Analysis.

### Analytics Engineering

- Data Ingestion.
- Analytical Transformations.
- Data Quality Profiling.
- KPI Standardization.
- Data Reconciliation.
- Reusable SQL Validation.
- Performance Engineering.
- Technical Documentation.
- Version Control.

---

## 23. Project Status

| Component | Status |
|---|---|
| Data Ingestion | Completed |
| Data Quality Profiling | Completed |
| Sales Performance Analysis | Completed |
| Customer Analytics | Completed — Verification Required |
| Cohort Retention Analysis | Completed — Verification Required |
| SQL Performance Optimization | Benchmarked |
| Data Quality Validation | Conditional Pass |
| Business Case Study | Completed |
| Portfolio Publication | Pending Final Verification |

Outstanding metric discrepancies and benchmark verification requirements are documented in the final business case study.

---

## 24. Author

**[Md Shahaduzzaman]**

Data Analytics | SQL | Python | Analytics Engineering

**GitHub:** https://github.com/Sahad66

**LinkedIn:**(https://www.linkedin.com/in/md-shahaduzzaman/)

**Project Category:** Advanced Data Analytics and Analytics Engineering Portfolio

---

## 25. Acknowledgements

The dataset used in this project was obtained from the UCI Machine Learning Repository.

**Dataset:** Online Retail

**Dataset Citation:** Chen, D. (2015). Online Retail. UCI Machine Learning Repository.

**DOI:** https://doi.org/10.24432/C5BW33

This project was developed for educational and portfolio purposes.

---

**Transforming raw transactional data into reliable, validated, and actionable business insights through SQL and analytics engineering.**
