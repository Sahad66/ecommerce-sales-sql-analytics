--Top 10 Products by Revenue
WITH product_sales AS (

    SELECT
        stock_code,

        MAX(description) AS product_description,

        SUM(quantity) AS total_quantity,

        SUM(line_amount) AS gross_revenue

    FROM analytics.vw_transaction_classification

    WHERE transaction_type = 'SALE'

    GROUP BY stock_code

),

ranked_products AS (

    SELECT
        *,

        DENSE_RANK() OVER (
            ORDER BY gross_revenue DESC
        ) AS revenue_rank

    FROM product_sales

)

SELECT
    revenue_rank,
    stock_code,
    product_description,
    total_quantity,

    ROUND(
        gross_revenue,
        2
    ) AS gross_revenue

FROM ranked_products

WHERE revenue_rank <= 10

ORDER BY revenue_rank, stock_code;