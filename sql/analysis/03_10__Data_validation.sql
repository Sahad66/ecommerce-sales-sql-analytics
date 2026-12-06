--data validation 

WITH validation AS (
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
        ) AS net_sales,

        COUNT(*) FILTER (
            WHERE transaction_type = 'REVIEW'
        ) AS review_transaction_count

    FROM analytics.vw_transaction_classification
)

SELECT
    ROUND(
        gross_sales - return_value - net_sales,
        4
    ) AS reconciliation_difference,

    CASE
        WHEN gross_sales - return_value - net_sales = 0
        THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_status,

    review_transaction_count

FROM validation;