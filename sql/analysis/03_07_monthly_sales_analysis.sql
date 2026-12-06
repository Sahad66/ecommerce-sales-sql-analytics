--monthly sales analysis 

WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', invoice_date)::DATE
            AS sales_month,

        SUM(line_amount) AS net_sales

    FROM analytics.vw_transaction_classification

    WHERE transaction_type IN ('SALE', 'RETURN')
      AND invoice_date IS NOT NULL

    GROUP BY 1
),

monthly_growth AS (
    SELECT
        sales_month,
        net_sales,

        LAG(net_sales) OVER (
            ORDER BY sales_month
        ) AS previous_month_sales

    FROM monthly_sales
),

final_result AS (
    SELECT
        sales_month,
        net_sales,

        ROUND(
            (net_sales - previous_month_sales)
            / NULLIF(previous_month_sales, 0)
            * 100,
            2
        ) AS mom_growth_pct

    FROM monthly_growth
)

SELECT
    'Highest Revenue Month' AS metric,
    sales_month,
    ROUND(net_sales, 2) AS metric_value
FROM (
    SELECT *
    FROM final_result
    ORDER BY net_sales DESC
    LIMIT 1
) a

UNION ALL

SELECT
    'Lowest Revenue Month',
    sales_month,
    ROUND(net_sales, 2)
FROM (
    SELECT *
    FROM final_result
    ORDER BY net_sales ASC
    LIMIT 1
) b

UNION ALL

SELECT
    'Highest MoM Growth',
    sales_month,
    mom_growth_pct
FROM (
    SELECT *
    FROM final_result
    WHERE mom_growth_pct IS NOT NULL
    ORDER BY mom_growth_pct DESC
    LIMIT 1
) c

UNION ALL

SELECT
    'Lowest MoM Growth',
    sales_month,
    mom_growth_pct
FROM (
    SELECT *
    FROM final_result
    WHERE mom_growth_pct IS NOT NULL
    ORDER BY mom_growth_pct ASC
    LIMIT 1
) d;