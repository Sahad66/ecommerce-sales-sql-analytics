----customer segmentation

WITH customer_value AS (

    SELECT
        customer_id,

        SUM(purchase_amount) AS total_purchase_value

    FROM analytics.vw_customer_purchase_base

    GROUP BY customer_id

),

customer_quartiles AS (

    SELECT
        customer_id,
        total_purchase_value,

        NTILE(4) OVER (
            ORDER BY total_purchase_value, customer_id
        ) AS value_quartile

    FROM customer_value

),

customer_segments AS (

    SELECT
        customer_id,
        total_purchase_value,
        value_quartile,

        CASE
            WHEN value_quartile = 4
                THEN 'HIGH VALUE'

            WHEN value_quartile = 3
                THEN 'UPPER MID VALUE'

            WHEN value_quartile = 2
                THEN 'LOWER MID VALUE'

            ELSE 'LOW VALUE'

        END AS customer_segment

    FROM customer_quartiles

)

SELECT
    customer_segment,

    COUNT(*) AS customer_count,

    ROUND(
        SUM(total_purchase_value),
        2
    ) AS total_purchase_value,

    ROUND(
        AVG(total_purchase_value),
        2
    ) AS average_customer_value,

    ROUND(
        SUM(total_purchase_value)
        / NULLIF(
            SUM(SUM(total_purchase_value)) OVER (),
            0
        ) * 100,
        2
    ) AS revenue_contribution_pct

FROM customer_segments

GROUP BY
    customer_segment,
    value_quartile

ORDER BY value_quartile DESC;