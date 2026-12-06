--Database Record Count and Reconciliation

WITH source_data AS (

    SELECT 541909 AS source_records

),

database_data AS (

    SELECT
        COUNT(*) AS database_records

    FROM raw.online_retail

)

SELECT
    s.source_records,

    d.database_records,

    s.source_records - d.database_records
        AS record_difference,

    CASE
        WHEN s.source_records = d.database_records
        THEN 'PASS'
        ELSE 'FAIL'
    END AS reconciliation_status

FROM source_data s

CROSS JOIN database_data d;



--2. Missing Values

SELECT
    COUNT(*) AS total_records,

    COUNT(*) FILTER (
        WHERE NULLIF(TRIM(invoice_no), '') IS NULL
    ) AS missing_invoice,

    COUNT(*) FILTER (
        WHERE NULLIF(TRIM(stock_code), '') IS NULL
    ) AS missing_stock_code,

    COUNT(*) FILTER (
        WHERE NULLIF(TRIM(description), '') IS NULL
    ) AS missing_description,

    COUNT(*) FILTER (
        WHERE NULLIF(TRIM(customer_id), '') IS NULL
    ) AS missing_customer_id,

    COUNT(*) FILTER (
        WHERE invoice_date IS NULL
    ) AS missing_invoice_date,

    COUNT(*) FILTER (
        WHERE unit_price IS NULL
    ) AS missing_unit_price

FROM raw.online_retail;


-- 2.1 Missing Customer ID Percentage

SELECT
    COUNT(*) AS total_records,

    COUNT(*) FILTER (
        WHERE NULLIF(TRIM(customer_id), '') IS NULL
    ) AS missing_customer_ids,

    ROUND(
        COUNT(*) FILTER (
            WHERE NULLIF(TRIM(customer_id), '') IS NULL
        )::NUMERIC
        / NULLIF(COUNT(*), 0) * 100,
        2
    ) AS missing_customer_id_pct

FROM raw.online_retail;


--3. Transaction Quality
--3.1 Transaction Quality Analysis


SELECT
    COUNT(*) AS total_records,

    COUNT(*) FILTER (
        WHERE quantity < 0
    ) AS negative_quantity_rows,

    COUNT(*) FILTER (
        WHERE invoice_no LIKE 'C%'
    ) AS cancellation_invoice_rows,

    COUNT(*) FILTER (
        WHERE quantity < 0
          AND invoice_no NOT LIKE 'C%'
    ) AS negative_without_cancellation,

    COUNT(*) FILTER (
        WHERE quantity < 0
          AND invoice_no IS NULL
    ) AS negative_with_missing_invoice,

    COUNT(*) FILTER (
        WHERE quantity = 0
    ) AS zero_quantity_rows,

    COUNT(*) FILTER (
        WHERE unit_price <= 0
    ) AS non_positive_unit_price_rows

FROM raw.online_retail;


--3.2 Potential Duplicate Groups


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
    COUNT(*) AS potential_duplicate_groups,

    COALESCE(
        SUM(occurrence_count), 0
    ) AS rows_in_duplicate_groups,

    COALESCE(
        SUM(occurrence_count - 1), 0
    ) AS potential_extra_rows

FROM duplicate_groups;


--4. Dataset Coverage

SELECT
    MIN(invoice_date)
        AS first_transaction_date,

    MAX(invoice_date)
        AS last_transaction_date,

    COUNT(
        DISTINCT NULLIF(TRIM(invoice_no), '')
    ) AS distinct_invoices,

    COUNT(
        DISTINCT NULLIF(TRIM(country), '')
    ) AS distinct_countries,

    COUNT(DISTINCT customer_id)
        AS distinct_customers,

    COUNT(DISTINCT stock_code)
        AS distinct_stock_codes,

    COUNT(DISTINCT DATE_TRUNC('month', invoice_date))
        AS total_observed_months

FROM raw.online_retail;