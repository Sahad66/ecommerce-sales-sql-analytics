--Product Performance

WITH product_sales AS (
    SELECT
        stock_code,

        MAX(description) AS product_name,

        SUM(line_amount) AS net_sales

    FROM analytics.vw_transaction_classification

    WHERE transaction_type IN ('SALE', 'RETURN')

    GROUP BY stock_code
),

ranked_products AS (
    SELECT
        stock_code,
        product_name,
        net_sales,

        ROW_NUMBER() OVER (
            ORDER BY net_sales DESC, stock_code
        ) AS product_rank,

        SUM(net_sales) OVER () AS total_revenue

    FROM product_sales
)

SELECT
    product_rank,
    stock_code,
    product_name,

    ROUND(net_sales, 2) AS product_revenue,

    ROUND(
        net_sales / NULLIF(total_revenue, 0) * 100,
        2
    ) AS contribution_pct,

    ROUND(
        SUM(net_sales) OVER (),
        2
    ) AS top_10_product_revenue

FROM ranked_products

WHERE product_rank <= 10

ORDER BY product_rank;