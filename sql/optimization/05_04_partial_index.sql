-create partial Index

CREATE INDEX IF NOT EXISTS
idx_online_retail_valid_sales_date

ON raw.online_retail (
    invoice_date
)

WHERE quantity > 0
  AND unit_price > 0
  AND invoice_no NOT LIKE 'C%';


--Bench Mark query


EXPLAIN (
    ANALYZE,
    BUFFERS
)
SELECT
    invoice_date,
    invoice_no,
    quantity,
    unit_price

FROM raw.online_retail

WHERE quantity > 0
  AND unit_price > 0
  AND invoice_no NOT LIKE 'C%'
  AND invoice_date >= '2011-01-01'
  AND invoice_date < '2011-02-01';

  