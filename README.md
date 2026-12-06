# E-Commerce Sales Performance Analytics

## Project Overview

An end-to-end SQL analytics project using PostgreSQL and Python to analyze e-commerce sales performance, product revenue, customer purchasing behavior, and monthly retention.

The project demonstrates advanced SQL analytics, data quality validation, KPI standardization, and query performance optimization.

## Business Problem

E-commerce transaction data requires reliable validation and standardized analytical transformations before it can support business decisions.

This project addresses challenges involving cancellations, returns, missing customer identifiers, revenue reporting, and customer retention analysis.

## Project Objectives

- Analyze gross sales, returns, and net sales.
- Identify monthly revenue trends.
- Rank products by revenue contribution.
- Analyze customer purchase frequency.
- Calculate repeat purchase rates.
- Perform monthly cohort retention analysis.
- Optimize SQL queries and benchmark performance.
- Validate analytical metrics using reconciliation tests.

## Dataset

**Source:** UCI Online Retail Dataset

**Link:** https://archive.ics.uci.edu/dataset/352/online+retail

The dataset contains transaction-level retail records from 2010–2011.

## Technology Stack

- PostgreSQL
- Advanced SQL
- Python
- pandas
- SQLAlchemy
- Git and GitHub

## Data Architecture

Raw Excel Dataset → Python Data Ingestion → PostgreSQL Raw Schema → Analytical SQL Views → Data Validation → Business Reporting

## Key SQL Techniques

- Common Table Expressions (CTEs)
- Window Functions
- Conditional Aggregation
- DENSE_RANK and LAG
- Cohort Analysis
- Customer Segmentation
- EXPLAIN ANALYZE
- B-tree and Composite Indexes
- Revenue Reconciliation
- Data Quality Testing

## Key Business Metrics

- Gross Sales
- Return Value
- Net Sales
- Total Orders
- Unique Customers
- Repeat Purchase Rate
- Historical Customer Purchase Value
- Monthly Customer Retention

## Project Results

Add verified results after running the SQL scripts:

- Net Sales: [Verified Result]
- Total Orders: [Verified Result]
- Unique Customers: [Verified Result]
- Repeat Purchase Rate: [Verified Result]
- Highest Revenue Month: [Verified Result]
- Query Performance Improvement: [Verified Result]

## Data Quality

The project includes validation for:

- Missing values
- Invalid transaction amounts
- Cancellation and return classification
- Potential duplicate records
- Revenue reconciliation
- Customer-level consistency
- Cohort retention boundaries

## How to Run

1. Install PostgreSQL and Python.
2. Download the UCI Online Retail dataset.
3. Create the `ecommerce_analytics` database.
4. Execute the schema creation scripts.
5. Configure local database credentials.
6. Run the Python ingestion script.
7. Execute SQL analysis and validation scripts in dependency order.
8. Review the generated analytical results.

## Business Insights

Document findings supported by actual SQL results.

## Limitations

- Missing customer identifiers affect customer-level analytics.
- The dataset covers a limited historical period.
- Return attribution requires additional assumptions.
- Observed customer value is not predictive lifetime value.
- Performance benchmarks depend on the execution environment.

## Future Improvements

- Dimensional star schema
- dbt transformations
- Automated data quality tests
- Incremental loading
- BI dashboards
- Cloud data warehouse integration

## Author

[Your Name]

**Focus:** Data Analytics and Analytics Engineering

**Project Type:** Portfolio / Learning Project