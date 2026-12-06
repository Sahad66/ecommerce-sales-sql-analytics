--Single Column Index Optimization

--Index  create

CREATE INDEX IF NOT EXISTS
idx_online_retail_customer_id

ON raw.online_retail (customer_id);


--Create Index then Query Execut

ANALYZE raw.online_retail;

EXPLAIN (
    ANALYZE,
    BUFFERS
)
SELECT
    customer_id,
    invoice_no,
    invoice_date,
    quantity,
    unit_price

FROM raw.online_retail

WHERE customer_id = '17850'

ORDER BY invoice_date DESC;


