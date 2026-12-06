-- Raw Data Quality Assessment


SELECT
    COUNT(*) AS total_rows,

    COUNT(*) FILTER (
        WHERE invoice_no IS NULL
    ) AS missing_invoice,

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
        WHERE quantity IS NULL
    ) AS missing_quantity,

    COUNT(*) FILTER (
        WHERE unit_price IS NULL
    ) AS missing_unit_price,

    COUNT(*) FILTER (
        WHERE quantity = 0
    ) AS zero_quantity,

    COUNT(*) FILTER (
        WHERE unit_price <= 0
    ) AS non_positive_price

FROM raw.online_retail;


--Duplicate Transaction Validation

WITH duplicate_groups AS (

    SELECT
        invoice_no,
        stock_code,
        description,
        quantity,
        invoice_date,
        unit_price,
        customer_id,
        country,

        COUNT(*) AS occurrence_count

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

)

SELECT
    COUNT(*) AS duplicate_groups,

    COALESCE(
        SUM(occurrence_count - 1),
        0
    ) AS potential_extra_rows

FROM duplicate_groups;