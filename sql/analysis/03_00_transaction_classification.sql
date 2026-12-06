--Create Reusable Transaction Classification View
CREATE OR REPLACE VIEW analytics.vw_transaction_classification AS

SELECT
    raw_row_id,
    invoice_no,
    stock_code,
    description,
    quantity,
    invoice_date,
    unit_price,
    customer_id,
    country,

    quantity * unit_price AS line_amount,

    CASE
        WHEN quantity > 0
             AND unit_price > 0
             AND invoice_no NOT LIKE 'C%'
        THEN 'SALE'

        WHEN quantity < 0
             AND unit_price > 0
             AND invoice_no LIKE 'C%'
        THEN 'RETURN'

        ELSE 'REVIEW'
    END AS transaction_type

FROM raw.online_retail;




-----------------------------------

SELECT 
    transaction_type ,
    count(*) as total_rows,
    ROUND(sum(line_amount),2) as total_Amount
from analytics.vw_transaction_classification

GROUP BY transaction_type

ORDER BY transaction_type ;

