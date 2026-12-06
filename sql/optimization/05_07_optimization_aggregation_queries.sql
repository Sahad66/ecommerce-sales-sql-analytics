EXPLAIN (
    ANALYZE,
    BUFFERS
)
SELECT
    stock_code,

    SUM(quantity * unit_price)
        AS gross_sales

FROM raw.online_retail

WHERE invoice_date >= '2011-01-01'
  AND invoice_date < '2011-02-01'
  AND quantity > 0
  AND unit_price > 0
  AND invoice_no NOT LIKE 'C%'

GROUP BY stock_code

ORDER BY gross_sales DESC;