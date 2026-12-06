-- raw data quality

WITH duplicate_groups AS (

    SELECT
        invoice_no,
        stock_code,
        description,
        quantity,
        invoice_date,
        unit_price,
        customer_id,
        country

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
    COUNT(*) AS total_records,

    COUNT(*) FILTER (
        WHERE customer_id IS NULL
    ) AS missing_customer_ids,

    COUNT(*) FILTER (
        WHERE invoice_no IS NULL
    ) AS missing_invoice_numbers,

    COUNT(*) FILTER (
        WHERE invoice_date IS NULL
    ) AS missing_invoice_dates,

    COUNT(*) FILTER (
        WHERE unit_price <= 0
    ) AS non_positive_unit_prices,

    (
        SELECT COUNT(*)
        FROM duplicate_groups
    ) AS potential_duplicate_groups

FROM raw.online_retail;


-- transectional classifiacation

WITH classification_check AS (

    SELECT
        transaction_type,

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

        END AS expected_transaction_type

    FROM analytics.vw_transaction_classification

)

SELECT
    COUNT(*) FILTER (
        WHERE transaction_type = 'SALE'
    ) AS sale_rows,

    COUNT(*) FILTER (
        WHERE transaction_type = 'RETURN'
    ) AS return_rows,

    COUNT(*) FILTER (
        WHERE transaction_type = 'REVIEW'
    ) AS review_rows,

    COUNT(*) FILTER (
        WHERE transaction_type
        IS DISTINCT FROM expected_transaction_type
    ) AS invalid_classification_rows

FROM classification_check;

-- Revenue Reconciliation

WITH revenue_summary AS (

    SELECT
        COALESCE(
            SUM(line_amount) FILTER (
                WHERE transaction_type = 'SALE'
            ), 0
        ) AS gross_sales,

        COALESCE(
            SUM(ABS(line_amount)) FILTER (
                WHERE transaction_type = 'RETURN'
            ), 0
        ) AS return_value,

        COALESCE(
            SUM(line_amount) FILTER (
                WHERE transaction_type IN (
                    'SALE', 'RETURN'
                )
            ), 0
        ) AS net_sales

    FROM analytics.vw_transaction_classification

)

SELECT
    ROUND(gross_sales, 2) AS gross_sales,

    ROUND(return_value, 2) AS return_value,

    ROUND(net_sales, 2) AS net_sales,

    ROUND(
        gross_sales - return_value - net_sales,
        4
    ) AS reconciliation_difference,

    CASE
        WHEN gross_sales - return_value - net_sales = 0
        THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_status

FROM revenue_summary;



--customer validation

WITH customer_summary AS (

    SELECT
        customer_id,

        COUNT(*) AS purchase_count,

        SUM(purchase_amount) AS purchase_value

    FROM analytics.vw_customer_purchase_base

    GROUP BY customer_id

),

customer_metrics AS (

    SELECT
        COUNT(*) AS unique_customers,

        COUNT(*) FILTER (
            WHERE purchase_count >= 2
        ) AS repeat_customers,

        COUNT(*) FILTER (
            WHERE purchase_count = 1
        ) AS one_time_customers,

        COALESCE(
            SUM(purchase_value), 0
        ) AS customer_view_revenue

    FROM customer_summary

),

raw_customer_revenue AS (

    SELECT
        COALESCE(
            SUM(line_amount), 0
        ) AS raw_revenue

    FROM analytics.vw_transaction_classification

    WHERE transaction_type = 'SALE'
      AND customer_id IS NOT NULL
      AND invoice_no IS NOT NULL
      AND invoice_date IS NOT NULL

)

SELECT
    c.unique_customers,

    c.repeat_customers,

    c.one_time_customers,

    ROUND(
        r.raw_revenue, 2
    ) AS raw_customer_revenue,

    ROUND(
        c.customer_view_revenue, 2
    ) AS customer_view_revenue,

    ROUND(
        r.raw_revenue - c.customer_view_revenue,
        4
    ) AS customer_revenue_difference,

    CASE
        WHEN c.unique_customers =
             c.repeat_customers + c.one_time_customers

         AND r.raw_revenue = c.customer_view_revenue

         AND c.unique_customers > 0

        THEN 'PASS'

        ELSE 'FAIL'

    END AS validation_status

FROM customer_metrics c

CROSS JOIN raw_customer_revenue r;



--cohort validation 

WITH cohort_metrics AS (

    SELECT
        COUNT(*) AS total_cohort_customers,

        COUNT(*) -
        COUNT(DISTINCT customer_id)
            AS duplicate_cohort_customers

    FROM analytics.vw_customer_cohort

),

customer_metrics AS (

    SELECT
        COUNT(DISTINCT customer_id)
            AS total_customers

    FROM analytics.vw_customer_purchase_base

),

retention_metrics AS (

    SELECT
        COUNT(*) AS invalid_retention_rows

    FROM analytics.vw_cohort_retention

    WHERE retention_rate_pct < 0
       OR retention_rate_pct > 100
       OR retention_rate_pct IS NULL
       OR retained_customers > cohort_size
       OR retained_customers < 0
       OR cohort_size <= 0
       OR cohort_index < 0
       OR (
           cohort_index = 0
           AND retained_customers <> cohort_size
       )

),

membership_difference AS (

    SELECT COUNT(*) AS mismatched_customers

    FROM (

        (
            SELECT DISTINCT customer_id
            FROM analytics.vw_customer_purchase_base

            EXCEPT

            SELECT customer_id
            FROM analytics.vw_customer_cohort
        )

        UNION ALL

        (
            SELECT customer_id
            FROM analytics.vw_customer_cohort

            EXCEPT

            SELECT DISTINCT customer_id
            FROM analytics.vw_customer_purchase_base
        )

    ) differences

)

SELECT
    c.total_cohort_customers,

    c.duplicate_cohort_customers,

    r.invalid_retention_rows,

    m.total_customers -
    c.total_cohort_customers
        AS cohort_customer_difference,

    d.mismatched_customers,

    CASE
        WHEN c.duplicate_cohort_customers = 0

         AND r.invalid_retention_rows = 0

         AND m.total_customers =
             c.total_cohort_customers

         AND d.mismatched_customers = 0

         AND c.total_cohort_customers > 0

         AND EXISTS (
             SELECT 1
             FROM analytics.vw_cohort_retention
         )

        THEN 'PASS'

        ELSE 'FAIL'

    END AS validation_status

FROM cohort_metrics c

CROSS JOIN customer_metrics m

CROSS JOIN retention_metrics r

CROSS JOIN membership_difference d;



--final test summary 


--Create Reusable Validation View

CREATE OR REPLACE VIEW
analytics.vw_data_quality_test_results AS

WITH duplicate_groups AS (

    SELECT 1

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

),

revenue AS (

    SELECT
        COALESCE(
            SUM(line_amount) FILTER (
                WHERE transaction_type = 'SALE'
            ), 0
        ) AS gross_sales,

        COALESCE(
            SUM(ABS(line_amount)) FILTER (
                WHERE transaction_type = 'RETURN'
            ), 0
        ) AS return_value,

        COALESCE(
            SUM(line_amount) FILTER (
                WHERE transaction_type IN (
                    'SALE', 'RETURN'
                )
            ), 0
        ) AS net_sales

    FROM analytics.vw_transaction_classification

),

test_results AS (

    -- Test 01: Raw Table Availability

    SELECT
        'RAW_TABLE_NOT_EMPTY' AS test_name,

        CASE
            WHEN COUNT(*) > 0
            THEN 'PASS'
            ELSE 'FAIL'
        END AS test_status

    FROM raw.online_retail

    UNION ALL

    -- Test 02: Raw Row Uniqueness

    SELECT
        'RAW_ROW_ID_UNIQUE',

        CASE
            WHEN COUNT(*) =
                 COUNT(DISTINCT raw_row_id)
            THEN 'PASS'
            ELSE 'FAIL'
        END

    FROM raw.online_retail

    UNION ALL

    -- Test 03: Missing Invoice Numbers

    SELECT
        'INVOICE_NUMBER_COMPLETENESS',

        CASE
            WHEN COUNT(*) FILTER (
                WHERE invoice_no IS NULL
            ) = 0
            THEN 'PASS'
            ELSE 'FAIL'
        END

    FROM raw.online_retail

    UNION ALL

    -- Test 04: Missing Invoice Dates

    SELECT
        'INVOICE_DATE_COMPLETENESS',

        CASE
            WHEN COUNT(*) FILTER (
                WHERE invoice_date IS NULL
            ) = 0
            THEN 'PASS'
            ELSE 'FAIL'
        END

    FROM raw.online_retail

    UNION ALL

    -- Test 05: Classification Row Count

    SELECT
        'CLASSIFICATION_ROW_COUNT',

        CASE
            WHEN (
                SELECT COUNT(*)
                FROM raw.online_retail
            ) = (
                SELECT COUNT(*)
                FROM analytics.vw_transaction_classification
            )
            THEN 'PASS'
            ELSE 'FAIL'
        END

    UNION ALL

    -- Test 06: Classification Rules

    SELECT
        'TRANSACTION_CLASSIFICATION_VALID',

        CASE
            WHEN COUNT(*) FILTER (

                WHERE transaction_type IS DISTINCT FROM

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
                    END

            ) = 0

            THEN 'PASS'
            ELSE 'FAIL'
        END

    FROM analytics.vw_transaction_classification

    UNION ALL

    -- Test 07: Revenue Reconciliation

    SELECT
        'REVENUE_RECONCILIATION',

        CASE
            WHEN gross_sales - return_value - net_sales = 0
            THEN 'PASS'
            ELSE 'FAIL'
        END

    FROM revenue

    UNION ALL

    -- Test 08: Customer Invoice Uniqueness

    SELECT
        'CUSTOMER_INVOICE_UNIQUE',

        CASE
            WHEN COUNT(*) =
                 COUNT(DISTINCT (
                     customer_id,
                     invoice_no
                 ))
            THEN 'PASS'
            ELSE 'FAIL'
        END

    FROM analytics.vw_customer_purchase_base

    UNION ALL

    -- Test 09: Customer Cohort Uniqueness

    SELECT
        'CUSTOMER_COHORT_UNIQUE',

        CASE
            WHEN COUNT(*) =
                 COUNT(DISTINCT customer_id)
            THEN 'PASS'
            ELSE 'FAIL'
        END

    FROM analytics.vw_customer_cohort

    UNION ALL

    -- Test 10: Cohort Customer Reconciliation

    SELECT
        'COHORT_CUSTOMER_RECONCILIATION',

        CASE
            WHEN (
                SELECT COUNT(DISTINCT customer_id)
                FROM analytics.vw_customer_purchase_base
            ) = (
                SELECT COUNT(*)
                FROM analytics.vw_customer_cohort
            )
            THEN 'PASS'
            ELSE 'FAIL'
        END

    UNION ALL

    -- Test 11: Monthly Activity Uniqueness

    SELECT
        'CUSTOMER_MONTH_ACTIVITY_UNIQUE',

        CASE
            WHEN COUNT(*) =
                 COUNT(DISTINCT (
                     customer_id,
                     activity_month
                 ))
            THEN 'PASS'
            ELSE 'FAIL'
        END

    FROM analytics.vw_customer_monthly_activity

    UNION ALL

    -- Test 12: Retention Range

    SELECT
        'RETENTION_RATE_VALID',

        CASE
            WHEN COUNT(*) > 0

             AND COUNT(*) FILTER (
                 WHERE retention_rate_pct < 0
                    OR retention_rate_pct > 100
                    OR retention_rate_pct IS NULL
                    OR retained_customers > cohort_size
                    OR retained_customers < 0
                    OR cohort_size <= 0
                    OR cohort_index < 0
             ) = 0

            THEN 'PASS'
            ELSE 'FAIL'
        END

    FROM analytics.vw_cohort_retention

    UNION ALL

    -- Test 13: Missing Customer IDs

    SELECT
        'CUSTOMER_ID_COMPLETENESS',

        CASE
            WHEN COUNT(*) FILTER (
                WHERE customer_id IS NULL
            ) = 0
            THEN 'PASS'
            ELSE 'REVIEW'
        END

    FROM raw.online_retail

    UNION ALL

    -- Test 14: Potential Duplicate Groups

    SELECT
        'POTENTIAL_DUPLICATE_TRANSACTIONS',

        CASE
            WHEN COUNT(*) = 0
            THEN 'PASS'
            ELSE 'REVIEW'
        END

    FROM duplicate_groups

    UNION ALL

    -- Test 15: Non-Positive Unit Prices

    SELECT
        'NON_POSITIVE_UNIT_PRICE',

        CASE
            WHEN COUNT(*) FILTER (
                WHERE unit_price <= 0
            ) = 0
            THEN 'PASS'
            ELSE 'REVIEW'
        END

    FROM raw.online_retail

    UNION ALL

    -- Test 16: REVIEW Transactions

    SELECT
        'TRANSACTION_REVIEW_REQUIRED',

        CASE
            WHEN COUNT(*) FILTER (
                WHERE transaction_type = 'REVIEW'
            ) = 0
            THEN 'PASS'
            ELSE 'REVIEW'
        END

    FROM analytics.vw_transaction_classification

)

SELECT
    test_name,
    test_status

FROM test_results;


-- view undividual test summary

SELECT
    test_name,
    test_status

FROM analytics.vw_data_quality_test_results

ORDER BY

    CASE test_status
        WHEN 'FAIL' THEN 1
        WHEN 'REVIEW' THEN 2
        WHEN 'PASS' THEN 3
        ELSE 4
    END,

    test_name;