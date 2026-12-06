--Composite Index

SELECT
    customer_id,
    invoice_date,
    invoice_no

FROM raw.online_retail

WHERE customer_id = '17850'

ORDER BY invoice_date DESC;


--Composite Index create

CREATE INDEX IF NOT EXISTS
idx_online_retail_customer_date

ON raw.online_retail (
    customer_id,
    invoice_date DESC
);


-------------
--Becnch Mark query

EXPLAIN (
    ANALYZE,
    BUFFERS
)
SELECT
    customer_id,
    invoice_date,
    invoice_no

FROM raw.online_retail

WHERE customer_id = '17850'

ORDER BY invoice_date DESC;