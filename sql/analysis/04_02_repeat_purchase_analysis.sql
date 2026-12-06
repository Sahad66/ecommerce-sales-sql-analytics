--Repeat Purchase Rate
WITH customer_frequency AS (

    SELECT
        customer_id,

        COUNT(*) AS purchase_count

    FROM analytics.vw_customer_purchase_base

    GROUP BY customer_id

)

SELECT
    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE purchase_count = 1
    ) AS one_time_customers,

    COUNT(*) FILTER (
        WHERE purchase_count >= 2
    ) AS repeat_customers,

    ROUND(
        COUNT(*) FILTER (
            WHERE purchase_count >= 2
        )::NUMERIC
        / NULLIF(COUNT(*), 0) * 100,
        2
    ) AS repeat_purchase_rate_pct

FROM customer_frequency;