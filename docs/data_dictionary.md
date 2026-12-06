In a data dictionary, you need to document the business meaning of tables and columns.

| Column | Data Type | Business Meaning | Quality Rule |
| :--- | :--- | :--- | :--- |
| raw_row_id | BIGINT | Technical Row Identifier | Unique, Not Null |
| invoice_no | TEXT | Invoice Identifier | Missing Values Review |
| stock_code | TEXT | Product Identifier | Missing Values Review |
| description| TEXT | Product Description | Missing Values Review |
| quantity   | INTEGER | Product Quantity | Negative Values Classify |
| invoice_date | TIMESTAMP | Transaction Date | Missing Values Review |
| unit_price | NUMERIC | Unit Price | Non-Positive Values Review |
| customer_id | TEXT | Customer Identifier | Missing Values Allowed |
| country | TEXT | Customer Country | Missing Values Review |
```[cite: 1]

