WITH summary AS (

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
        WHEN ABS(
            gross_sales - return_value - net_sales
        ) < 0.0001
        THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_status

FROM summary;