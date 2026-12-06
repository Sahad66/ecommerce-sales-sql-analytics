--Revenue Contribution Analysis


WITH product_revenue AS (

    SELECT
        stock_code,

        SUM(line_amount) AS revenue

    FROM analytics.vw_transaction_classification

    WHERE transaction_type = 'SALE'

    GROUP BY stock_code

)

SELECT
    stock_code,

    ROUND(revenue, 2) AS revenue,

    ROUND(
        revenue
        / NULLIF(
            SUM(revenue) OVER (),
            0
        ) * 100,
        2
    ) AS revenue_contribution_pct

FROM product_revenue

ORDER BY revenue DESC;


--Running Total Revenue


WITH monthly_sales AS (

    SELECT
        DATE_TRUNC(
            'month',
            invoice_date
        )::DATE AS sales_month,

        SUM(
            CASE
                WHEN transaction_type IN (
                    'SALE',
                    'RETURN'
                )
                THEN line_amount
                ELSE 0
            END
        ) AS net_sales

    FROM analytics.vw_transaction_classification

    WHERE invoice_date IS NOT NULL

    GROUP BY 1

)

SELECT
    sales_month,

    ROUND(net_sales, 2) AS net_sales,

    ROUND(
        SUM(net_sales) OVER (
            ORDER BY sales_month
            ROWS BETWEEN UNBOUNDED PRECEDING
                     AND CURRENT ROW
        ),
        2
    ) AS cumulative_net_sales

FROM monthly_sales

ORDER BY sales_month;