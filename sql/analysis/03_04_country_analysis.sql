--Country-Wise Sales Analysis

WITH country_sales AS (

    SELECT
        country,

        SUM(
            CASE
                WHEN transaction_type = 'SALE'
                THEN line_amount

                WHEN transaction_type = 'RETURN'
                THEN line_amount

                ELSE 0
            END
        ) AS net_sales,

        COUNT(DISTINCT invoice_no)
            FILTER (
                WHERE transaction_type = 'SALE'
            ) AS total_orders

    FROM analytics.vw_transaction_classification

    GROUP BY country

)

SELECT
    country,

    ROUND(net_sales, 2) AS net_sales,

    total_orders,

    DENSE_RANK() OVER (
        ORDER BY net_sales DESC
    ) AS country_rank

FROM country_sales

ORDER BY net_sales DESC;

