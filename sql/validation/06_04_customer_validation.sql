--Validation 1 — Invoice Grain Uniqueness

SELECT
    customer_id,
    invoice_no,
    COUNT(*) AS duplicate_count

FROM analytics.vw_customer_purchase_base

GROUP BY
    customer_id,
    invoice_no

HAVING COUNT(*) > 1;


--Validation 2 — Customer Purchase Count

WITH customer_frequency AS (

    SELECT
        customer_id,
        COUNT(*) AS purchase_count

    FROM analytics.vw_customer_purchase_base

    GROUP BY customer_id

)

SELECT
    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE purchase_count = 1
    ) AS one_time_customers,

    COUNT(*) FILTER (
        WHERE purchase_count >= 2
    ) AS repeat_customers,

    COUNT(*) -
    (
        COUNT(*) FILTER (
            WHERE purchase_count = 1
        )
        +
        COUNT(*) FILTER (
            WHERE purchase_count >= 2
        )
    ) AS difference

FROM customer_frequency;


--Validation 3 — Customer Purchase Value

WITH raw_customer_sales AS (

    SELECT
        COALESCE(
            SUM(line_amount),
            0
        ) AS gross_sales

    FROM analytics.vw_transaction_classification

    WHERE transaction_type = 'SALE'
      AND customer_id IS NOT NULL
      AND invoice_no IS NOT NULL
      AND invoice_date IS NOT NULL

),

customer_view_sales AS (

    SELECT
        COALESCE(
            SUM(purchase_amount),
            0
        ) AS gross_sales

    FROM analytics.vw_customer_purchase_base

)

SELECT
    ROUND(r.gross_sales, 2) AS raw_customer_sales,

    ROUND(v.gross_sales, 2) AS view_customer_sales,

    ROUND(
        r.gross_sales - v.gross_sales,
        4
    ) AS difference,

    CASE
        WHEN ABS(
            r.gross_sales - v.gross_sales
        ) < 0.0001
        THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_status

FROM raw_customer_sales r
CROSS JOIN customer_view_sales v;