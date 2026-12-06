--Monthly Sales Performance

WITH monthly_sales AS (

    SELECT
        DATE_TRUNC(
            'month',
            invoice_date
        )::DATE AS sales_month,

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
            ) AS total_orders

    FROM analytics.vw_transaction_classification

    WHERE invoice_date IS NOT NULL

    GROUP BY 1

)

SELECT
    sales_month,

    ROUND(gross_sales, 2) AS gross_sales,

    ROUND(return_value, 2) AS return_value,

    ROUND(
        gross_sales - return_value,
        2
    ) AS net_sales,

    total_orders

FROM monthly_sales

ORDER BY sales_month;






--------------------------------------

--Month-over-Month Revenue Growth-----

--------------------------------------


WITH monthly_sales AS (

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
        ) AS net_sales

    FROM analytics.vw_transaction_classification

    WHERE invoice_date IS NOT NULL

    GROUP BY 1

),

sales_with_previous_month AS (

    SELECT
        sales_month,
        net_sales,

        LAG(net_sales) OVER (
            ORDER BY sales_month
        ) AS previous_month_sales,

        LAG(sales_month) OVER (
            ORDER BY sales_month
        ) AS previous_month_date

    FROM monthly_sales

)

SELECT
    sales_month,

    ROUND(net_sales, 2) AS net_sales,

    ROUND(
        previous_month_sales,
        2
    ) AS previous_month_sales,

    CASE
        WHEN previous_month_date =
             (sales_month - INTERVAL '1 month')::DATE
        THEN ROUND(
            (
                net_sales - previous_month_sales
            ) / NULLIF(
                previous_month_sales,
                0
            ) * 100,
            2
        )
        ELSE NULL
    END AS mom_growth_pct

FROM sales_with_previous_month

ORDER BY sales_month;