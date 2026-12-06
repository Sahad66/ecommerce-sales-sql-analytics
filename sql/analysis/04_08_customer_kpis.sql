--Customet Kpis

WITH customer_summary AS (

    SELECT
        customer_id,
        COUNT(*) AS purchase_count,
        SUM(purchase_amount) AS total_purchase_value

    FROM analytics.vw_customer_purchase_base

    GROUP BY customer_id

)

SELECT
    COUNT(*) AS total_identifiable_customers,

    SUM(purchase_count) AS total_valid_purchase_invoices,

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
    ) AS repeat_purchase_rate,

    ROUND(
        SUM(total_purchase_value),  2
    ) AS total_historical_gross_purchase_value

FROM customer_summary;