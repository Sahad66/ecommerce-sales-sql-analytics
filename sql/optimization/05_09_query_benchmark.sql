-- Query 1 — Customer Purchase History

EXPLAIN (ANALYZE, BUFFERS)

SELECT
    customer_id,
    invoice_no,
    invoice_date,
    quantity,
    unit_price

FROM raw.online_retail

WHERE customer_id = '17850'

ORDER BY invoice_date DESC;



--Optimization

CREATE INDEX IF NOT EXISTS
idx_online_retail_customer_date

ON raw.online_retail (
    customer_id,
    invoice_date DESC
);

ANALYZE raw.online_retail;


--alter optimization

EXPLAIN (ANALYZE, BUFFERS)

SELECT
    customer_id,
    invoice_no,
    invoice_date,
    quantity,
    unit_price

FROM raw.online_retail

WHERE customer_id = '17850'

ORDER BY invoice_date DESC;


-- Result Validation

SELECT
    COUNT(*) AS total_rows,

    COUNT(DISTINCT invoice_no)
        AS distinct_invoices,

    ROUND(
        SUM(quantity * unit_price),
        2
    ) AS total_transaction_value

FROM raw.online_retail

WHERE customer_id = '17850';



---Query 2 — Date Range Filtering


--Before Optimization

EXPLAIN (ANALYZE, BUFFERS)

SELECT *
FROM raw.online_retail

WHERE DATE(invoice_date) = DATE '2011-01-10';


--Date Index

CREATE INDEX IF NOT EXISTS
idx_online_retail_invoice_date

ON raw.online_retail (invoice_date);

ANALYZE raw.online_retail;


-- After Optimization

EXPLAIN (ANALYZE, BUFFERS)

SELECT *
FROM raw.online_retail

WHERE invoice_date >= TIMESTAMP '2011-01-10'
  AND invoice_date < TIMESTAMP '2011-01-11';


  --Result Validation

  WITH original_query AS (

    SELECT raw_row_id

    FROM raw.online_retail

    WHERE DATE(invoice_date) = DATE '2011-01-10'

),

optimized_query AS (

    SELECT raw_row_id

    FROM raw.online_retail

    WHERE invoice_date >= TIMESTAMP '2011-01-10'
      AND invoice_date < TIMESTAMP '2011-01-11'

),

differences AS (

    (
        SELECT raw_row_id FROM original_query

        EXCEPT ALL

        SELECT raw_row_id FROM optimized_query
    )

    UNION ALL

    (
        SELECT raw_row_id FROM optimized_query

        EXCEPT ALL

        SELECT raw_row_id FROM original_query
    )

)

SELECT
    (SELECT COUNT(*) FROM original_query)
        AS original_rows,

    (SELECT COUNT(*) FROM optimized_query)
        AS optimized_rows,

    COUNT(*) AS mismatched_rows,

    CASE
        WHEN COUNT(*) = 0
        THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_status

FROM differences;


--Query 3 — Monthly Product Revenue


EXPLAIN (ANALYZE, BUFFERS)

SELECT
    stock_code,

    SUM(quantity * unit_price)
        AS gross_sales

FROM raw.online_retail

WHERE DATE_TRUNC('month', invoice_date)
      = TIMESTAMP '2011-01-01'

  AND quantity > 0
  AND unit_price > 0
  AND invoice_no NOT LIKE 'C%'

GROUP BY stock_code

ORDER BY gross_sales DESC;


--Partial Index

CREATE INDEX IF NOT EXISTS
idx_online_retail_valid_sales_date

ON raw.online_retail (invoice_date)

WHERE quantity > 0
  AND unit_price > 0
  AND invoice_no NOT LIKE 'C%';

ANALYZE raw.online_retail;


--After Optimization


EXPLAIN (ANALYZE, BUFFERS)

SELECT
    stock_code,

    SUM(quantity * unit_price)
        AS gross_sales

FROM raw.online_retail

WHERE invoice_date >= TIMESTAMP '2011-01-01'
  AND invoice_date < TIMESTAMP '2011-02-01'

  AND quantity > 0
  AND unit_price > 0
  AND invoice_no NOT LIKE 'C%'

GROUP BY stock_code

ORDER BY gross_sales DESC;


--Result Validation

WITH original_query AS (

    SELECT
        stock_code,
        SUM(quantity * unit_price) AS gross_sales

    FROM raw.online_retail

    WHERE DATE_TRUNC('month', invoice_date)
          = TIMESTAMP '2011-01-01'

      AND quantity > 0
      AND unit_price > 0
      AND invoice_no NOT LIKE 'C%'

    GROUP BY stock_code

),

optimized_query AS (

    SELECT
        stock_code,
        SUM(quantity * unit_price) AS gross_sales

    FROM raw.online_retail

    WHERE invoice_date >= TIMESTAMP '2011-01-01'
      AND invoice_date < TIMESTAMP '2011-02-01'

      AND quantity > 0
      AND unit_price > 0
      AND invoice_no NOT LIKE 'C%'

    GROUP BY stock_code

),

differences AS (

    (
        SELECT * FROM original_query
        EXCEPT ALL
        SELECT * FROM optimized_query
    )

    UNION ALL

    (
        SELECT * FROM optimized_query
        EXCEPT ALL
        SELECT * FROM original_query
    )

)

SELECT
    (SELECT COUNT(*) FROM original_query)
        AS original_product_count,

    (SELECT COUNT(*) FROM optimized_query)
        AS optimized_product_count,

    COUNT(*) AS mismatched_rows,

    CASE
        WHEN COUNT(*) = 0
        THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_status

FROM differences;