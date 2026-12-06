# E-Commerce Sales Performance Analytics

## Final Business Case Study

**Project Type:** End-to-End Analytics Engineering Portfolio Project  
**Domain:** E-Commerce and Retail Analytics  
**Data Source:** UCI Online Retail Dataset  
**Technology Stack:** PostgreSQL, Advanced SQL, Python, pandas, SQLAlchemy, Git and GitHub

---

## 1. Executive Summary

This project presents an end-to-end analytical solution designed to evaluate e-commerce sales performance, product revenue, customer purchasing behavior, customer retention, data quality, and database query performance.

The project processed 541,909 historical retail transaction records covering 38 countries between December 2010 and December 2011.

Using Python-based data ingestion, PostgreSQL analytical transformations, advanced SQL techniques, and reusable data quality checks, the project established a structured foundation for business decision-making.

### Key Project Outcomes

| Performance Indicator | Result |
|---|---:|
| Total Transaction Records | 541,909 |
| Gross Sales | £10,666,684.54 |
| Return Value | £896,812.49 |
| Net Sales | £9,769,872.05 |
| Total Valid Sales Orders | 19,960 |
| Identifiable Purchasing Customers | 4,338 |
| Repeat Purchase Rate | 65.58% |
| Gross Average Order Value | £534.40 |
| Maximum Observed Query Time Reduction | 98.10% |
| Data Quality Tests | 16 |
| Reported Failed Tests | 0 |
| Data Quality Status | CONDITIONAL PASS |

The project demonstrates how raw transactional data can be transformed into structured business insights through analytical engineering practices.

Outstanding reporting discrepancies and data quality exceptions require verification before production-level use.

---

## 2. Business Background

E-commerce businesses generate substantial volumes of transactional data involving customer purchases, product sales, cancellations, returns, and geographical sales activities.

Without standardized analytical processes, these records may produce inconsistent revenue calculations, unreliable customer metrics, and misleading business conclusions.

The analyzed dataset contains several challenges, including:

- Missing customer identifiers.
- Missing product descriptions.
- Cancellation transactions.
- Negative transaction quantities.
- Non-positive unit prices.
- Potential duplicate transaction records.
- Incomplete historical observation periods.

These challenges establish the need for a reliable analytical framework that preserves raw data while applying documented business rules and validation controls.

---

## 3. Business Problem

The primary business problem is the absence of a standardized and validated analytical process for evaluating e-commerce performance.

Raw transaction records cannot directly support reliable business decisions without addressing transaction classification, data completeness, revenue reconciliation, and analytical consistency.

### 3.1 Key Business Questions

The project addresses the following business questions:

1. What are the total gross sales, return value, and net sales?
2. How significantly do returns affect revenue performance?
3. Which products generate the highest revenue?
4. Which countries contribute the most revenue and sales orders?
5. How frequently do customers make repeat purchases?
6. How does customer retention vary across monthly cohorts?
7. How can customers be segmented according to historical purchase value?
8. Which data quality issues affect analytical reliability?
9. How can analytical SQL query performance be improved?

---

## 4. Project Objectives

### 4.1 Business Objectives

- Establish standardized revenue KPIs.
- Analyze sales and product performance.
- Identify geographical revenue concentration.
- Evaluate customer purchasing behavior.
- Measure repeat purchase and customer retention rates.
- Identify opportunities for revenue improvement.
- Support evidence-based customer engagement strategies.

### 4.2 Technical Objectives

- Develop a reproducible Python data ingestion process.
- Establish a structured PostgreSQL analytical environment.
- Preserve original raw transaction records.
- Implement reusable SQL analytical views.
- Apply advanced SQL analytical techniques.
- Optimize database query performance.
- Establish data quality and reconciliation controls.
- Document analytical assumptions and limitations.

---

## 5. Business Stakeholders

| Stakeholder | Analytical Requirements |
|---|---|
| Business Management | Revenue performance and business growth |
| Finance Team | Gross sales, returns, and net sales reconciliation |
| Sales Team | Product and geographical sales performance |
| Marketing Team | Customer segmentation and repeat purchase behavior |
| Customer Retention Team | Cohort analysis and retention measurement |
| Data Analytics Team | Reliable KPIs and analytical reporting |
| Data Engineering Team | Data integrity, performance, and reproducibility |

These stakeholders represent the intended users of the analytical solution rather than confirmed participants in a commercial deployment.

---

## 6. Dataset Overview

| Attribute | Description |
|---|---|
| Dataset Name | UCI Online Retail Dataset |
| Data Source | UCI Machine Learning Repository |
| Source Format | Excel |
| Total Records | 541,909 |
| Distinct Invoices | 25,900 |
| Distinct Countries | 38 |
| First Transaction | 2010-12-01 08:26:00 |
| Last Transaction | 2011-12-09 12:50:00 |
| Currency | GBP |
| Data Granularity | Transaction line |
| Database | PostgreSQL |
| Database Name | ecommerce_analytics |
| Raw Table | raw.online_retail |

**Dataset Source:**

https://archive.ics.uci.edu/dataset/352/online+retail

### 6.1 Dataset Attributes

| Attribute | Business Description |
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

## 7. Technology Stack

| Technology | Purpose |
|---|---|
| PostgreSQL 18.1 | Database management and analytical processing |
| Advanced SQL | Business analysis and analytical transformations |
| Python | Data ingestion |
| pandas | Dataset processing |
| SQLAlchemy | Python-to-database connectivity |
| PostgreSQL Views | Reusable analytical transformations |
| PostgreSQL Indexes | Query performance optimization |
| Git | Version control |
| GitHub | Portfolio documentation |
| Markdown | Technical and business reporting |

---

## 8. Solution Architecture

The project follows a layered analytical architecture that separates raw data ingestion, analytical transformations, business calculations, and validation processes.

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
            +------------------------+
            |                        |
            v                        v
     Sales Analytics         Customer Analytics
            |                        |
            |                Cohort and Retention
            |                        |
            +-----------+------------+
                        |
                        v
             Performance Optimization
                        |
                        v
               Data Quality Testing
                        |
                        v
               Business Case Study
```

### 8.1 Architectural Principles

- Preserve original raw data.
- Separate ingestion from analytical transformations.
- Standardize business calculations.
- Use reusable analytical SQL views.
- Validate analytical outputs.
- Optimize queries without intentionally changing business results.
- Document data quality exceptions.

---

## 9. Project Implementation Methodology

| Phase | Implementation |
|---|---|
| Day 1 | Business requirements and project setup |
| Day 2 | Data ingestion and quality profiling |
| Day 3 | Sales performance analytics |
| Day 4 | Customer analytics and cohort retention |
| Day 5 | SQL performance optimization |
| Day 6 | Data validation and quality testing |
| Day 7 | Business case study and portfolio documentation |

The supplied analytical reports cover Day 2 through Day 6. Day 1 and Day 7 represent the surrounding project workflow.

---

## 10. Data Ingestion and Quality Profiling

### 10.1 Data Loading Validation

The source Excel dataset was loaded into PostgreSQL using Python-based data ingestion.

| Validation Metric | Result |
|---|---:|
| Source Records | 541,909 |
| Database Records | 541,909 |
| Record Difference | 0 |
| Record Loading Percentage | 100% |
| Reconciliation Status | PASS |

The source and database record counts were successfully reconciled.

This confirms row-count consistency but does not independently establish field-level data accuracy.

### 10.2 Missing Value Analysis

| Column | Missing Records | Missing Percentage |
|---|---:|---:|
| Invoice Number | 0 | 0.00% |
| Stock Code | 0 | 0.00% |
| Product Description | 1,454 | 0.27% |
| Customer ID | 135,080 | 24.93% |
| Invoice Date | 0 | 0.00% |
| Unit Price | 0 | 0.00% |

Missing customer identifiers represent the most significant data completeness issue.

Approximately one-quarter of the transaction records cannot be directly attributed to identifiable customers.

### 10.3 Transaction Quality Analysis

| Quality Metric | Result |
|---|---:|
| Negative Quantity Rows | 10,624 |
| Cancellation Invoice Rows | 10,624 |
| Negative Without Cancellation | 1,136 |
| Non-Positive Unit Price Rows | 2,517 |
| Potential Duplicate Groups | 4,879 |

Potential duplicate groups were identified for further business investigation rather than automatically removed.

### 10.4 Data Handling Strategy

The project adopts the following data handling principles:

- Preserve the original raw dataset.
- Include eligible anonymous transactions in overall sales reporting.
- Exclude unidentified customers from customer-level analytics.
- Preserve product records with missing descriptions.
- Investigate potential duplicates before applying deduplication.
- Separate non-standard transactions from primary revenue metrics.

---

## 11. Transaction Classification Framework

A rule-based transaction classification framework was implemented to distinguish sales, returns, and transactions requiring further investigation.

### 11.1 Classification Rules

| Transaction Condition | Classification |
|---|---|
| Positive quantity, positive unit price, non-cancellation invoice | SALE |
| Negative quantity, positive unit price, cancellation invoice | RETURN |
| Other unmatched transaction conditions | REVIEW |

### 11.2 Classification Results

| Transaction Type | Record Count | Percentage |
|---|---:|---:|
| SALE | 530,104 | 97.82% |
| RETURN | 9,288 | 1.71% |
| REVIEW | 2,517 | 0.46% |
| Total | 541,909 | 100.00% |

Percentages may not sum to exactly 100% because of rounding.

### 11.3 Classification Validation

- Total Classified Records: 541,909
- Invalid Classification Rows: 0
- Classification Rule Validation: PASS

The classification process assigned every raw transaction record to one of the defined transaction categories.

REVIEW transactions were excluded from primary revenue KPIs pending further investigation.

These classifications represent analytical business rules rather than independently verified accounting classifications.

---

## 12. KPI Standardization

Standardized KPI definitions were established to ensure consistent business reporting.

| KPI | Business Definition |
|---|---|
| Transaction Value | Quantity multiplied by Unit Price |
| Gross Sales | Total transaction value classified as SALE |
| Return Value | Absolute transaction value classified as RETURN |
| Net Sales | Gross Sales minus Return Value |
| Total Orders | Distinct invoices associated with valid SALE transactions |
| Unique Customers | Distinct identifiable purchasing customers |
| Gross Average Order Value | Gross Sales divided by Total Orders |
| Return Value Ratio | Return Value divided by Gross Sales |
| Repeat Purchase Rate | Customers with multiple purchase invoices divided by identifiable purchasing customers |
| Historical Customer Purchase Value | Total observed gross purchase value associated with identifiable customers |
| Monthly Cohort Retention | Active cohort customers in a given month divided by original cohort size |

---

## 13. Sales Performance Analysis

### 13.1 Revenue Performance

| Business KPI | Result |
|---|---:|
| Gross Sales | £10,666,684.54 |
| Return Value | £896,812.49 |
| Net Sales | £9,769,872.05 |
| Total Sales Orders | 19,960 |
| Unique Purchasing Customers | 4,338 |
| Gross Average Order Value | £534.40 |
| Return Value Ratio | 8.41% |

### Business Interpretation

The analyzed transactions generated approximately £10.67 million in gross sales.

After accounting for classified returns, net sales amounted to approximately £9.77 million.

Classified returns reduced gross sales by approximately £896,812, representing 8.41% of gross sales.

This establishes return management as an important area for further business investigation.

### 13.2 Revenue Reconciliation

```text
Gross Sales       = £10,666,684.54
Return Value      =    £896,812.49
Net Sales         =  £9,769,872.05
Difference        =          £0.00
```

**Revenue Reconciliation Status:** PASS

The calculated revenue metrics demonstrate internal arithmetic consistency within the defined classification framework.

### 13.3 Monthly Sales Performance

| Monthly Performance Metric | Result |
|---|---:|
| Highest Monthly Net Sales | £1,461,756.25 |
| Lowest Monthly Net Sales | £433,668.01 |
| Highest Month-over-Month Growth | 46.66% |
| Lowest Month-over-Month Growth | -70.33% |

### Business Interpretation

The reported monthly results demonstrate substantial variation in revenue performance throughout the observation period.

The highest monthly revenue was more than three times the lowest monthly revenue.

However, the specific months associated with these values were not included in the supplied reports.

December 2011 contains incomplete transaction coverage. Therefore, the reported negative growth rate should not be interpreted as evidence of business deterioration without checking the corresponding observation period.

---

## 14. Product Performance Analysis

### 14.1 Product Revenue Results

| Product Performance Metric | Result |
|---|---|
| Highest Revenue Product Label | DOTCOM POSTAGE |
| Combined Top 10 Product Revenue | £969,068.14 |
| Top Product Revenue Contribution | 2.11% |
| Top 10 Revenue Contribution | 9.92% |

### 14.2 Business Interpretation

The ten highest-revenue product categories or transaction labels generated approximately £969,068, equivalent to 9.92% of total net sales.

DOTCOM POSTAGE was identified as the highest-revenue product label.

However, postage-related transaction codes may represent service or administrative charges rather than physical merchandise.

The business should distinguish merchandise revenue from shipping-related and administrative transaction categories before making inventory or product assortment decisions.

### 14.3 Business Opportunities

- Identify high-revenue physical merchandise.
- Investigate product-level return patterns.
- Evaluate revenue concentration across products.
- Develop product bundling strategies.
- Separate merchandise revenue from non-merchandise charges.

---

## 15. Geographical Sales Analysis

### 15.1 Country Performance

| Performance Metric | Result |
|---|---|
| Highest Revenue Country | United Kingdom |
| United Kingdom Net Sales | £8,209,930.48 |
| United Kingdom Sales Orders | 18,019 |
| Total Countries | 38 |
| UK Net Sales Contribution | 84.03% |
| UK Sales Order Contribution | 90.28% |
| Other Countries Net Sales | £1,559,941.57 |

### 15.2 Business Interpretation

The United Kingdom represents the dominant market within the analyzed dataset, contributing approximately 84.03% of total net sales and 90.28% of valid sales orders.

This demonstrates substantial geographical revenue concentration.

Although the United Kingdom provides the primary revenue base, dependence on a single market may expose the business to market-specific risks.

International markets collectively generated approximately £1.56 million in net sales.

### 15.3 Business Opportunities

- Protect and strengthen the primary UK customer base.
- Evaluate international market performance.
- Identify countries with growth potential.
- Investigate geographical differences in returns.
- Evaluate market diversification opportunities.

Further country-level profitability and operational data would be required before making market expansion decisions.

---

## 16. Customer Purchase Behavior Analysis

### 16.1 Customer Analytics Results

| Customer Metric | Result |
|---|---:|
| Total Identifiable Purchasing Customers | 4,338 |
| Valid Customer Purchase Invoices | 18,532 |
| One-Time Customers | 1,493 |
| Repeat Customers | 2,845 |
| Repeat Purchase Rate | 65.58% |
| One-Time Customer Rate | 34.42% |
| Historical Gross Customer Purchase Value | £8,911,407.90 |
| Average Purchase Invoices per Customer | 4.27 |

### 16.2 Business Interpretation

The customer analysis identified 4,338 identifiable purchasing customers.

Among these customers, 2,845 completed multiple purchases, resulting in a repeat purchase rate of 65.58%.

The remaining 1,493 customers completed only one observed purchase, representing 34.42% of identifiable purchasing customers.

These one-time customers represent a potential audience for customer re-engagement initiatives.

### 16.3 Customer Revenue Coverage

| Revenue Coverage Metric | Result |
|---|---:|
| Overall Gross Sales | £10,666,684.54 |
| Identifiable Customer Gross Purchase Value | £8,911,407.90 |
| Gross Sales Outside Customer Purchase Scope | £1,755,276.64 |
| Identifiable Customer Revenue Coverage | 83.54% |

Approximately 83.54% of gross sales are represented within the identifiable customer purchase analysis.

The remaining gross sales fall outside the defined customer purchase scope.

This difference should not be interpreted as lost revenue. It reflects the difference between overall sales reporting and eligible customer-level analytics.

### 16.4 Business Opportunities

- Investigate one-time customer purchasing patterns.
- Develop targeted re-engagement campaigns.
- Improve customer identification processes.
- Evaluate repeat purchase frequency.
- Test personalized product recommendations.

---

## 17. Customer Cohort and Retention Analysis

### 17.1 Cohort Methodology

Customers were grouped according to the month of their first observed valid purchase.

Monthly customer activity was then evaluated relative to the original cohort month.

The retention calculation follows:

`Monthly Retention Rate = Active Cohort Customers / Original Cohort Size × 100`

### 17.2 Cohort Results

| Cohort Metric | Result |
|---|---:|
| Total Cohort Customers | 4,338 |
| Largest Cohort Size | 885 |
| Smallest Cohort Size | 41 |
| Highest Reported Month 1 Retention | 36.61% |
| Lowest Reported Month 1 Retention | 15.04% |
| Month 1 Retention Range | 21.57 percentage points |

### 17.3 Business Interpretation

Month 1 retention varied considerably across customer cohorts.

The reported retention rates ranged from 15.04% to 36.61%, demonstrating differences in observed purchasing activity following customers' initial purchase months.

This variation provides an opportunity to investigate differences in customer acquisition periods, product purchasing patterns, and customer engagement.

However, the supplied reports do not identify the specific months associated with the largest, smallest, highest-retention, or lowest-retention cohorts.

### 17.4 Business Opportunities

- Investigate cohorts with relatively low Month 1 retention.
- Evaluate first-purchase customer experience.
- Test post-purchase engagement initiatives.
- Develop relevant product recommendations.
- Monitor retention using comparable observation windows.

The first observed purchase within the dataset does not necessarily represent the customer's actual first-ever purchase.

---

## 18. Customer Value Segmentation

### 18.1 Segmentation Methodology

Customers were divided into four relative value segments based on their historical gross purchase value.

The segmentation uses quartile-based ranking rather than predicted customer lifetime value.

### 18.2 Segmentation Results

| Customer Segment | Customer Count | Customer Share |
|---|---:|---:|
| High Value | 1,084 | 24.99% |
| Upper Mid Value | 1,084 | 24.99% |
| Lower Mid Value | 1,085 | 25.01% |
| Low Value | 1,085 | 25.01% |
| Total | 4,338 | 100.00% |

### 18.3 Proposed Customer Engagement Strategy

| Segment | Proposed Business Strategy |
|---|---|
| High Value | Loyalty programs and relevant premium offers |
| Upper Mid Value | Cross-selling and personalized recommendations |
| Lower Mid Value | Purchase frequency improvement initiatives |
| Low Value | Targeted re-engagement and relevant introductory offers |

### 18.4 Business Interpretation

Customer segmentation provides a structured foundation for differentiated engagement strategies.

However, the approximately equal customer counts result from the quartile-based segmentation method.

The supplied reports do not establish the revenue contribution of each segment. Therefore, no conclusion is made regarding the proportion of revenue generated by high-value customers.

Additional segment-level revenue analysis is recommended before allocating marketing budgets.

---

## 19. SQL Performance Optimization

### 19.1 Optimization Objective

The performance engineering phase focused on reducing analytical SQL execution times while maintaining analytical result consistency.

### 19.2 Benchmark Environment

| Environment Attribute | Result |
|---|---|
| Database | PostgreSQL |
| PostgreSQL Version | 18.1 |
| Operating Environment | Windows, 64-bit |
| Total Table Records | 541,909 |
| Reported Table Size | 65 MB |
| Benchmark Date | 2026-12-05 |
| Total Queries Benchmarked | 3 |

### 19.3 Optimization Techniques

- Single-column B-tree indexes.
- Composite indexes.
- Partial indexes.
- SARGable date filtering.
- SQL query rewriting.
- EXPLAIN ANALYZE.
- Execution time benchmarking.
- Analytical result reconciliation.

### 19.4 Performance Benchmark Results

| Query | Before (ms) | After (ms) | Execution Time Reduction |
|---|---:|---:|---:|
| Customer Purchase History | 12.073 | 0.229 | 98.10% |
| Date Range Filtering | 144.307 | 17.014 | 88.21% |
| Monthly Product Revenue | 392.467 | 51.418 | 86.90% |

### 19.5 Performance Improvement Summary

| Performance Metric | Result |
|---|---:|
| Total Queries Benchmarked | 3 |
| Queries with Reduced Execution Time | 3 |
| Queries with Performance Degradation | 0 |
| Maximum Execution Time Reduction | 98.10% |
| Minimum Execution Time Reduction | 86.90% |
| Mean Percentage Reduction | 91.07% |

The improvement percentages were calculated using:

`Execution Time Reduction (%) = (Before Time - After Time) / Before Time × 100`

### 19.6 Indexing Strategy

| Index Name | Index Type | Purpose |
|---|---|---|
| online_retail_pkey | Primary Key | Raw record identifier integrity |
| idx_online_retail_customer_id | Single Column | Customer filtering |
| idx_online_retail_invoice_date | Single Column | Date filtering |
| idx_online_retail_customer_date | Composite | Customer purchase history |
| idx_online_retail_valid_sales_date | Partial | Valid sales date filtering |

### 19.7 Engineering Interpretation

All three reported benchmark queries demonstrated reduced execution times after optimization.

The customer purchase history query achieved the largest percentage reduction, while the monthly product revenue query achieved the largest absolute execution time reduction.

The results demonstrate the potential benefits of appropriate indexing and query rewriting for analytical workloads.

Date range filtering and monthly product revenue queries have individually reported PASS validation statuses.

The customer purchase history query requires separate result-equivalence verification because its individual validation result was not documented.

### 19.8 Engineering Decisions

- Retain the primary key index.
- Retain indexes with demonstrated workload benefits.
- Investigate overlapping customer indexes.
- Monitor index storage and maintenance overhead.
- Validate query results before accepting optimization changes.
- Repeat performance measurements under comparable conditions.

The reported total index storage requires further verification because the supplied storage figures and index-to-table ratio are inconsistent.

Performance results represent the local benchmark environment and should not be interpreted as guaranteed production performance.

---

## 20. Data Quality and Analytical Validation

### 20.1 Validation Framework

The project established reusable SQL validation checks covering raw data integrity, transaction classification, revenue reconciliation, customer consistency, and cohort retention.

### 20.2 Final Test Summary

| Validation Metric | Reported Result |
|---|---:|
| Total Tests | 16 |
| Passed Tests | 12 |
| Failed Tests | 0 |
| Review Required | 4 |
| Test Pass Rate | 75.00% |
| Review Rate | 25.00% |

### 20.3 Analytical Reconciliation

| Validation Area | Reported Result |
|---|---|
| Source-to-Database Record Reconciliation | PASS |
| Transaction Classification Rules | PASS |
| Revenue Reconciliation | PASS |
| Revenue Reconciliation Difference | £0.00 |
| Customer Revenue Difference | £0.00 |
| Customer Validation | PASS — Count Verification Required |
| Cohort Customer Difference | 0 |
| Duplicate Cohort Customers | 0 |
| Duplicate Customer-Month Rows | 0 |
| Invalid Cohort Memberships | 0 |
| Invalid Retention Rows | 0 |
| Cohort Validation | PASS |

### 20.4 Data Quality Exceptions

| Exception | Record or Group Count |
|---|---:|
| Missing Customer Identifiers | 135,080 |
| Potential Duplicate Groups | 4,879 |
| Non-Positive Unit Price Rows | 2,517 |
| REVIEW Transactions | 2,517 |

These exceptions may overlap and should not be added together to estimate the total number of affected records.

### 20.5 Data Quality Assessment

The supplied Day 6 report records 12 passed tests, zero failed tests, and four checks requiring further business review.

The reported data quality status is CONDITIONAL PASS.

However, the inconsistent customer count between the Day 4 and Day 6 reports must be resolved before the customer validation status can be considered fully verified.

---

## 21. Key Business Findings

### Finding 1 — Strong Historical Sales Volume

The analyzed transactions generated approximately £10.67 million in gross sales and £9.77 million in net sales.

These results establish a historical baseline for evaluating retail revenue performance.

### Finding 2 — Returns Have a Material Revenue Impact

Classified returns totaled £896,812.49, equivalent to 8.41% of gross sales.

Investigating the causes of avoidable returns may provide opportunities to improve net sales.

### Finding 3 — Geographical Revenue Concentration

The United Kingdom contributed approximately 84.03% of total net sales.

This demonstrates a high level of dependence on the primary geographical market.

### Finding 4 — Repeat Purchasing Is Common

Approximately 65.58% of identifiable purchasing customers completed multiple observed purchases.

Repeat customers represent an important audience for continued customer engagement.

### Finding 5 — One-Time Customers Represent a Re-engagement Opportunity

A total of 1,493 customers completed only one observed purchase.

Further investigation may identify opportunities to encourage additional purchases.

### Finding 6 — Customer Retention Varies Across Cohorts

Reported Month 1 retention rates ranged from 15.04% to 36.61%.

The variation suggests opportunities to investigate customer acquisition and post-purchase engagement patterns.

### Finding 7 — Missing Customer Information Limits Analytical Coverage

Approximately 24.93% of raw transaction records lack customer identifiers.

Improving customer identification could increase the coverage of customer-level reporting.

### Finding 8 — Product Revenue Requires Business Classification

DOTCOM POSTAGE was identified as the highest-revenue product label.

Separating merchandise, shipping charges, and administrative transaction codes would improve the usefulness of product performance reporting.

### Finding 9 — SQL Optimization Demonstrated Substantial Performance Benefits

The three benchmarked queries achieved execution time reductions ranging from 86.90% to 98.10%.

These results demonstrate the potential engineering benefits of indexing and query rewriting within the local PostgreSQL environment.

### Finding 10 — Data Quality Requires Continuous Monitoring

Although no failed tests were reported, four quality checks require further business review.

Continuous validation and documented exception handling remain necessary for reliable analytical reporting.

---

## 22. Business Recommendations

| Recommendation | Proposed Priority | Success Measurement |
|---|---|---|
| Investigate avoidable returns | High | Return value ratio and net sales |
| Improve customer identification | High | Missing Customer ID percentage |
| Re-engage one-time customers | High | Repeat purchase rate |
| Improve customer retention | High | Month 1 and subsequent retention |
| Investigate potential duplicates | High | Confirmed duplicate count and revenue impact |
| Develop customer segmentation strategies | Medium | Incremental revenue and repeat purchases |
| Evaluate geographical diversification | Medium | Revenue contribution by country |
| Separate merchandise and service revenue | Medium | Product reporting accuracy |
| Maintain database performance | Medium | Execution time and index storage |
| Establish continuous quality monitoring | High | Failed tests and unresolved exceptions |

These recommendations represent proposed actions based on analytical findings. Their effectiveness has not been established through implementation or controlled experimentation.

---

## 23. Potential Business Impact

### 23.1 Return Reduction Scenario

Current classified return value:

**£896,812.49**

If avoidable return value could be reduced while gross sales and other relevant conditions remained unchanged, the following illustrative improvements in net sales could occur:

| Relative Return Value Reduction | Potential Net Sales Improvement |
|---|---:|
| 5% | £44,840.62 |
| 10% | £89,681.25 |
| 15% | £134,521.87 |
| 20% | £179,362.50 |

Under a hypothetical 10% reduction in classified return value:

- Current Net Sales: £9,769,872.05
- Potential Improvement: £89,681.25
- Illustrative Net Sales: £9,859,553.30

These figures are hypothetical scenarios, not achieved revenue improvements or profit forecasts.

### 23.2 Customer Re-engagement Scenario

The analysis identified 1,493 one-time customers.

| Hypothetical Conversion Rate | Approximate Additional Repeat Customers |
|---|---:|
| 5% | 75 |
| 10% | 149 |
| 15% | 224 |
| 20% | 299 |

If approximately 149 one-time customers completed an additional purchase, the repeat purchase rate could increase from 65.58% to approximately 69.02%, assuming the original customer population remained unchanged.

Actual results would depend on customer behavior, campaign effectiveness, observation periods, and implementation costs.

### 23.3 Engineering Impact

The project demonstrates potential technical benefits through:

- Faster analytical SQL execution.
- Reusable business logic.
- Standardized KPI definitions.
- Improved analytical traceability.
- Structured data quality monitoring.
- Reduced risk of inconsistent reporting.

No production-level cost savings or realized commercial impact were measured.

---

## 24. Proposed Business Implementation Roadmap

| Phase | Proposed Activities | Expected Deliverable |
|---|---|---|
| Phase 1 | Resolve reporting discrepancies and investigate quality exceptions | Validated analytical dataset |
| Phase 2 | Analyze return causes and merchandise categories | Return and product performance report |
| Phase 3 | Develop customer engagement and retention initiatives | Customer retention strategy |
| Phase 4 | Implement dimensional data modeling | Analytical star schema |
| Phase 5 | Automate transformations and quality checks | Reproducible analytics pipeline |
| Phase 6 | Develop business intelligence dashboards | Interactive business reporting |
| Phase 7 | Monitor analytical performance and quality | Continuous monitoring framework |

---

## 25. Project Deliverables

The project documentation and implementation workflow include the following deliverables:

| Deliverable | Purpose |
|---|---|
| Python Data Ingestion Scripts | Load source data into PostgreSQL |
| PostgreSQL Raw Schema | Preserve transaction records |
| Data Quality Profiling Report | Document initial data quality |
| Sales Performance Analysis | Evaluate revenue and sales performance |
| Customer Analytics Report | Analyze customer behavior |
| Cohort Retention Analysis | Evaluate observed monthly retention |
| Customer Segmentation | Classify historical customer value |
| SQL Performance Benchmark | Measure query execution improvements |
| Data Validation Report | Document analytical consistency |
| Data Dictionary | Standardize dataset definitions |
| KPI Dictionary | Standardize business metrics |
| README Documentation | Explain project implementation |
| Final Business Case Study | Present consolidated business findings |

The existence and completeness of individual implementation files should be confirmed against the final GitHub repository.

---

## 26. Skills Demonstrated

### 26.1 Data Analytics

- Sales performance analysis.
- Product revenue analysis.
- Geographical sales analysis.
- Customer behavior analysis.
- Customer segmentation.
- Cohort retention analysis.
- Business KPI development.
- Business recommendation development.

### 26.2 Advanced SQL

- Common Table Expressions.
- Window functions.
- Conditional aggregation.
- Ranking functions.
- Month-over-month analysis.
- Customer cohort calculations.
- Reusable analytical views.
- Revenue reconciliation.

### 26.3 Analytics Engineering

- Raw data ingestion.
- Analytical transformation design.
- Data quality profiling.
- KPI standardization.
- Data validation.
- Query performance optimization.
- Indexing strategies.
- Technical documentation.
- Reproducible analytical workflows.

---

## 27. Project Limitations

The following limitations must be considered when interpreting the project results:

1. Approximately 24.93% of raw transaction records lack customer identifiers.

2. Potential duplicate transaction groups require further business validation.

3. Transactions classified as REVIEW are excluded from primary sales KPIs.

4. Transaction classification is based on predefined analytical business rules.

5. Returns cannot always be reliably linked to their original sales.

6. Historical gross customer purchase value does not represent predictive customer lifetime value.

7. The dataset covers a limited historical observation period.

8. December 2011 represents an incomplete calendar month.

9. The first observed purchase may not represent a customer's actual first purchase.

10. Recent customer cohorts may have incomplete retention observation windows.

11. Product profitability cannot be determined without cost and margin information.

12. Revenue reconciliation establishes internal arithmetic consistency rather than independent accounting accuracy.

13. SQL performance results depend on hardware, database configuration, caching, and workload conditions.

14. Some reported customer metrics and index storage measurements require additional verification.

15. Business recommendations and financial scenarios have not been validated through real-world implementation.

---

## 28. Future Improvements

### 28.1 Dimensional Data Modeling

Develop a star schema containing:

- Fact Sales.
- Dimension Customer.
- Dimension Product.
- Dimension Date.
- Dimension Country.

### 28.2 Analytics Engineering with dbt

Introduce modular transformations, reusable models, data tests, documentation, and dependency management.

### 28.3 Automated Data Pipelines

Implement automated ingestion, incremental loading, transformation orchestration, and validation processes.

### 28.4 Business Intelligence

Develop Power BI dashboards covering:

- Executive sales performance.
- Product and geographical performance.
- Customer purchasing behavior.
- Customer cohort retention.
- Data quality monitoring.

### 28.5 Cloud Data Warehouse Integration

Evaluate migration or replication of analytical workloads into a cloud data warehouse such as Google BigQuery.

### 28.6 Production Engineering

Introduce:

- Docker-based environments.
- Apache Airflow orchestration.
- Automated quality assertions.
- CI/CD workflows.
- Pipeline monitoring.
- Performance regression testing.

---

## 29. Final Verification Notes

The following reporting discrepancies were identified during consolidation of the project reports.

| Verification Area | Issue | Case Study Treatment |
|---|---|---|
| Unique Customers | Day 4 reports 4,338; Day 6 reports 4,388 | Uses 4,338 provisionally, supported by customer segment and cohort totals |
| Valid Customer Invoices | KPI section reports 18,532; narrative reports 8,532 | Uses 18,532 provisionally |
| Highest Month 1 Retention | KPI section reports 36.61%; narrative reports 38.61% | Uses 36.61% provisionally |
| Largest Cohort | Narrative confuses cohort size and total customer count | Uses reported cohort size of 885 |
| Monthly Revenue Periods | Month names are missing | Reports revenue amounts without assigning months |
| Segment Revenue Contribution | Actual contribution percentages are missing | No revenue concentration claim made |
| Query 1 Improvement | Reported percentage differs from calculation | Recalculated as 98.10% |
| Query 2 Baseline | Narrative contains an inconsistent execution time | Uses benchmark table value of 144.307 ms |
| Query 1 Result Validation | Individual result-equivalence status is missing | Pending verification |
| Index Storage | Reported storage and ratio are inconsistent | Excluded from final storage conclusions |

Derived percentages and scenario calculations were calculated from the supplied KPI values.

The original SQL outputs should be reviewed to resolve the outstanding discrepancies before final portfolio publication.

---

## 30. Final Project Assessment

| Assessment Area | Status |
|---|---|
| Data Ingestion | COMPLETED |
| Data Quality Profiling | COMPLETED |
| Sales Performance Analysis | COMPLETED |
| Customer Analytics | COMPLETED — Verification Required |
| Cohort Retention Analysis | COMPLETED — Verification Required |
| Customer Segmentation | COMPLETED |
| SQL Performance Benchmarking | COMPLETED — Verification Required |
| Revenue Reconciliation | PASS |
| Reported Data Quality Tests | 12 PASS, 0 FAIL, 4 REVIEW |
| Overall Data Quality Status | CONDITIONAL PASS |
| Business Case Study | COMPLETED |
| Analytics Engineering Readiness | CONDITIONALLY READY |
| Portfolio Publication Readiness | Pending Final Verification |

---

## 31. Conclusion

The E-Commerce Sales Performance Analytics project demonstrates an end-to-end approach to transforming raw retail transaction data into structured analytical insights using PostgreSQL, Python, and advanced SQL.

The project analyzed 541,909 transaction records and established standardized metrics for sales revenue, product performance, geographical contribution, customer purchasing behavior, and monthly retention.

The analysis identified approximately £9.77 million in net sales, 4,338 identifiable purchasing customers, and a repeat purchase rate of 65.58%.

The performance optimization phase demonstrated execution time reductions of up to 98.10% across the evaluated analytical queries.

The data quality validation phase established a structured framework for analytical reconciliation and exception monitoring.

Although data quality exceptions and reporting discrepancies remain, the project provides a practical foundation for further analytics engineering development.

The next development phase should focus on resolving outstanding verification issues, dimensional data modeling, automated transformations, pipeline orchestration, and business intelligence integration.

**Final Project Outcome:** End-to-end analytical workflow with documented business findings, reusable SQL transformations, performance benchmarks, and data quality controls.

**Final Data Quality Status:** CONDITIONAL PASS

**Analytics Engineering Readiness:** CONDITIONALLY READY

**Project Type:** Analytics Engineering and Advanced Data Analytics Portfolio Project

---

## 32. References

1. UCI Machine Learning Repository — Online Retail Dataset  
   https://archive.ics.uci.edu/dataset/352/online+retail

2. Day 2 — Data Quality Profiling Report

3. Day 3 — Sales Performance Analysis

4. Day 4 — Customer Analytics Report

5. Day 5 — SQL Performance Benchmark Report

6. Day 6 — Data Validation and Quality Report

---

**End of Business Case Study**