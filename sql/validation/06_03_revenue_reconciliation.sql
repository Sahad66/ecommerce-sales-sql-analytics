--Revenue Reconciliation

WITH revenue_summary AS (

    SELECT
        COALESCE(
            SUM(line_amount)
            FILTER (
                WHERE transaction_type = 'SALE'
            ),
            0
        ) AS gross_sales,

        COALESCE(
            SUM(ABS(line_amount))
            FILTER (
                WHERE transaction_type = 'RETURN'
            ),
            0
        ) AS return_value,

        COALESCE(
            SUM(line_amount)
            FILTER (
                WHERE transaction_type IN (
                    'SALE',
                    'RETURN'
                )
            ),
            0
        ) AS direct_net_sales

    FROM analytics.vw_transaction_classification

)

SELECT
    ROUND(gross_sales, 2) AS gross_sales,

    ROUND(return_value, 2) AS return_value,

    ROUND(
        gross_sales - return_value,
        2
    ) AS calculated_net_sales,

    ROUND(
        direct_net_sales,
        2
    ) AS direct_net_sales,

    ROUND(
        gross_sales
        - return_value
        - direct_net_sales,
        4
    ) AS reconciliation_difference,

    CASE
        WHEN ABS(
            gross_sales
            - return_value
            - direct_net_sales
        ) < 0.0001
        THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_status

FROM revenue_summary;



--Monthly Revenue Reconciliation

WITH monthly_revenue AS (

    SELECT
        DATE_TRUNC(
            'month',
            invoice_date
        )::DATE AS sales_month,

        SUM(
            CASE
                WHEN transaction_type = 'SALE'
                THEN line_amount
                WHEN transaction_type = 'RETURN'
                THEN line_amount
                ELSE 0
            END
        ) AS monthly_net_sales

    FROM analytics.vw_transaction_classification

    WHERE invoice_date IS NOT NULL

    GROUP BY 1

),

overall_revenue AS (

    SELECT
        COALESCE(
            SUM(line_amount),
            0
        ) AS overall_net_sales

    FROM analytics.vw_transaction_classification

    WHERE transaction_type IN (
        'SALE',
        'RETURN'
    )
      AND invoice_date IS NOT NULL

)

SELECT
    ROUND(
        COALESCE(SUM(m.monthly_net_sales), 0),
        2
    ) AS sum_of_monthly_sales,

    ROUND(
        MAX(o.overall_net_sales),
        2
    ) AS overall_net_sales,

    ROUND(
        COALESCE(SUM(m.monthly_net_sales), 0)
        - MAX(o.overall_net_sales),
        4
    ) AS difference,

    CASE
        WHEN ABS(
            COALESCE(SUM(m.monthly_net_sales), 0)
            - MAX(o.overall_net_sales)
        ) < 0.0001
        THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_status

FROM overall_revenue o
LEFT JOIN monthly_revenue m ON TRUE;