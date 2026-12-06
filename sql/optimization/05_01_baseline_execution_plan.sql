------------------

ANALYZE raw.online_retail;

-------------------------

--এবার Customer Purchase History Query Execute করো।

EXPLAIN (
    ANALYZE,
    BUFFERS,
    VERBOSE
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


--Sequential Scan

SELECT *
FROM raw.online_retail;


--Index Scan

SELECT *
FROM raw.online_retail
WHERE customer_id = '17850';