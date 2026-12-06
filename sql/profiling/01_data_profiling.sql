-- — Total Records
SELECT
    COUNT(*) AS total_records
FROM raw.online_retail;


--— Unique Invoice Count

select 
    count(DISTINCT invoice_no)
        as unique_invoices
from raw.online_retail


--Missing Value Analysis

    -- select 
    --     count(*) as total_rows,

    --     count(*) filter(
    --         where invoice_no is null
    --     ) as missing_invoice,
        
    -- from raw.online_retail


SELECT
    COUNT(*) AS total_rows,

    COUNT(*) FILTER (
        WHERE invoice_no IS NULL
    ) AS missing_invoice
    

    COUNT(*) FILTER (
        WHERE stock_code IS NULL
    ) AS missing_stock_code,

    COUNT(*) FILTER (
        WHERE description IS NULL
    ) AS missing_description,

    COUNT(*) FILTER (
        WHERE customer_id IS NULL
    ) AS missing_customer_id,

    COUNT(*) FILTER (
        WHERE invoice_date IS NULL
    ) AS missing_invoice_date,

    COUNT(*) FILTER (
        WHERE unit_price IS NULL
    ) AS missing_unit_price

FROM raw.online_retail;



--Negative Quantity

select
    count(*) as negative_quantity_rows
from raw.online_retail
where quantity < 0 ;

--Cancellation Invoice

select 
    count(*) as Cancellation_rows
from raw.online_retail
where invoice_no like 'c%';


--Cancellation vs Negative Quantity

SELECT
    count(*) filter(
        where invoice_no like 'C%'
        and quantity < 0
    ) as Cancellation_rows,

    count(*) filter(
        where quantity < 0
    ) as negative_quantity_rows,

    count(*)filter(
        where invoice_no like 'C%'
            and quantity < 0
    ) as both_conditions,

count(*)filter(
    where quantity < 0
        and(
            invoice_no not like 'C%'
            or invoice_no is null
        )
) as negative_without_cancellation

from raw.online_retail



--Duplicate Record Analysis


SELECT
    invoice_no,
    stock_code,
    description,
    quantity,
    invoice_date,
    unit_price,
    customer_id,
    country,
    COUNT(*) AS duplicate_count

FROM raw.online_retail

GROUP BY
    invoice_no,
    stock_code,
    description,
    quantity,
    invoice_date,
    unit_price,
    customer_id,
    country

HAVING COUNT(*) > 1

ORDER BY duplicate_count DESC;


--Date Range & Country Analysis

SELECT
    MIN(invoice_date) AS first_transaction,
    MAX(invoice_date) AS last_transaction
FROM raw.online_retail;


--Country Distribution

SELECT
    country,
    COUNT(*) AS transection_lines
from raw.online_retail
group by country
order by transection_lines DESC



