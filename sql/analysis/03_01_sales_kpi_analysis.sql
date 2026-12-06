WITH sales_summary AS (

    SELECT
        SUM(
            CASE
                WHEN transaction_type = 'SALE'
                THEN line_amount
                ELSE 0
            END
        ) AS gross_sales,

        SUM(
            CASE
                WHEN transaction_type = 'RETURN'
                THEN ABS(line_amount)
                ELSE 0
            END
        ) AS return_value,

        COUNT(DISTINCT invoice_no)
            FILTER (
                WHERE transaction_type = 'SALE'
            ) AS total_orders,

        COUNT(DISTINCT customer_id)
            FILTER (
                WHERE transaction_type = 'SALE'
                  AND customer_id IS NOT NULL
            ) AS unique_customers

    FROM analytics.vw_transaction_classification

)

SELECT
    ROUND(gross_sales, 2) AS gross_sales,

    ROUND(return_value, 2) AS return_value,

    ROUND(
        gross_sales - return_value,
        2
    ) AS net_sales,

    total_orders,
    unique_customers,

    ROUND(
        gross_sales / NULLIF(total_orders, 0),
        2
    ) AS gross_average_order_value

FROM sales_summary;