WITH customer_metrics AS (

    SELECT
        customer_id,

        COUNT(*) AS purchase_count,

        SUM(purchase_amount)
            AS total_purchase_value

    FROM analytics.vw_customer_purchase_base

    GROUP BY customer_id

),

customer_segments AS (

    SELECT
        customer_id,
        purchase_count,
        total_purchase_value,

        NTILE(4) OVER (
            ORDER BY total_purchase_value
        ) AS value_quartile

    FROM customer_metrics

)

SELECT
    customer_id,
    purchase_count,

    ROUND(
        total_purchase_value,  2
    ) AS total_purchase_value,

    CASE
        WHEN value_quartile = 4
            THEN 'HIGH VALUE'

        WHEN value_quartile = 3
            THEN 'UPPER MID VALUE'

        WHEN value_quartile = 2
            THEN 'LOWER MID VALUE'

        ELSE 'LOW VALUE'
    END AS customer_segment

FROM customer_segments

ORDER BY total_purchase_value DESC;