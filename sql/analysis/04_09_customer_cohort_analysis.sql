-- Largest এবং Smallest Cohort

WITH cohort_summary AS (

    SELECT
        cohort_month,
        COUNT(*) AS cohort_size

    FROM analytics.vw_customer_cohort

    GROUP BY cohort_month

)
SELECT
    'Largest Cohort' AS metric,
    cohort_month,
    cohort_size

FROM (
    SELECT * 
    FROM cohort_summary
    ORDER BY cohort_size DESC, cohort_month
    LIMIT 1
) a

UNION ALL 

SELECT
    'Smallest Cohort',
    cohort_month,
    cohort_size

FROM (
    SELECT *
    FROM cohort_summary
    ORDER BY cohort_size ASC, cohort_month
    LIMIT 1
) b;


-- Highest and Lowest Month 1 Retention

WITH observation_window AS (

    SELECT
        MAX(invoice_date)::DATE AS last_observed_date

    FROM raw.online_retail

),

cohort_summary AS (

    SELECT
        c.cohort_month,

        COUNT(*) AS cohort_size,

        COUNT(a.customer_id) AS retained_customers

        FROM analytics.vw_customer_cohort c

        LEFT JOIN analytics.vw_customer_monthly_activity a

        ON c.customer_id = a.customer_id

        AND a.activity_month =
            (c.cohort_month + INTERVAL '1 month')::DATE

    CROSS JOIN observation_window w

    WHERE
        (c.cohort_month + INTERVAL '2 months'
         - INTERVAL '1 day')::DATE
        <= w.last_observed_date

    GROUP BY c.cohort_month

),

retention_summary AS (

    SELECT
        cohort_month,
        cohort_size,
        retained_customers,

        ROUND(
            retained_customers::NUMERIC
            / NULLIF(cohort_size, 0) * 100,
            2
        ) AS retention_rate_pct

    FROM cohort_summary

)

SELECT
    'Highest Month 1 Retention' AS metric,
    cohort_month,
    cohort_size,
    retained_customers,
    retention_rate_pct

FROM (
    SELECT *
    FROM retention_summary
    ORDER BY retention_rate_pct DESC, cohort_month
    LIMIT 1
) a

UNION ALL

SELECT
    'Lowest Month 1 Retention',
    cohort_month,
    cohort_size,
    retained_customers,
    retention_rate_pct

FROM (
    SELECT *
    FROM retention_summary
    ORDER BY retention_rate_pct ASC, cohort_month
    LIMIT 1
) b;