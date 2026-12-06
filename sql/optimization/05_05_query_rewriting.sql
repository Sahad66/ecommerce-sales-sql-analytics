--Less Efficient Query Pattern

SELECT *
FROM raw.online_retail

WHERE DATE(invoice_date) = '2011-01-10';


--Better Query Pattern

SELECT *
FROM raw.online_retail

WHERE invoice_date >= '2011-01-10'
  AND invoice_date < '2011-01-11';


--Date Index  create

CREATE INDEX IF NOT EXISTS
idx_online_retail_invoice_date

ON raw.online_retail (invoice_date);


--Before/After Benchmark

EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM raw.online_retail
WHERE DATE(invoice_date) = '2011-01-10';



EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM raw.online_retail
WHERE invoice_date >= '2011-01-10'
  AND invoice_date < '2011-01-11';





