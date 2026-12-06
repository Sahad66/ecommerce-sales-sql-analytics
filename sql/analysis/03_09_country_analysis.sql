WITH country_sales AS (
    SELECT
        country,

        SUM(line_amount) AS net_sales,

        COUNT(DISTINCT invoice_no) FILTER (
            WHERE transaction_type = 'SALE'
        ) AS total_orders

    FROM analytics.vw_transaction_classification

    WHERE transaction_type IN ('SALE', 'RETURN')
      AND country IS NOT NULL

    GROUP BY country
)

SELECT
    country,

    ROUND(net_sales, 2) AS net_sales,

    total_orders,

    DENSE_RANK() OVER (
        ORDER BY net_sales DESC
    ) AS revenue_rank,

    DENSE_RANK() OVER (
        ORDER BY total_orders DESC
    ) AS order_rank

FROM country_sales

ORDER BY revenue_rank;