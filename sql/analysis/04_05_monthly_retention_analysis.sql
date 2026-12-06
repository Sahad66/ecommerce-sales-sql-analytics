--Monthly Customer Activity

CREATE OR REPLACE VIEW
analytics.vw_customer_monthly_activity AS

SELECT
    customer_id,

    DATE_TRUNC(
        'month',
        purchase_date
    )::DATE AS activity_month,

    COUNT(*) AS monthly_purchase_count,

    SUM(purchase_amount)
        AS monthly_purchase_value

FROM analytics.vw_customer_purchase_base

GROUP BY
    customer_id,
    DATE_TRUNC('month', purchase_date)::DATE;




--Advanced Monthly Cohort Retention


WITH cohort_activity AS (

    SELECT
        c.customer_id,
        c.cohort_month,
        a.activity_month,

        (
            EXTRACT(
                YEAR FROM a.activity_month
            )::INTEGER
            -
            EXTRACT(
                YEAR FROM c.cohort_month
            )::INTEGER
        ) * 12

        +

        (
            EXTRACT(
                MONTH FROM a.activity_month
            )::INTEGER
            -
            EXTRACT(
                MONTH FROM c.cohort_month
            )::INTEGER
        ) AS cohort_index

    FROM analytics.vw_customer_cohort c

    JOIN analytics.vw_customer_monthly_activity a
        ON c.customer_id = a.customer_id

),

cohort_size AS (

    SELECT
        cohort_month,

        COUNT(*) AS total_customers

    FROM analytics.vw_customer_cohort

    GROUP BY cohort_month

),

retention AS (

    SELECT
        cohort_month,
        cohort_index,

        COUNT(DISTINCT customer_id)
            AS retained_customers

    FROM cohort_activity

    GROUP BY
        cohort_month,
        cohort_index

)

SELECT
    r.cohort_month,
    r.cohort_index,

    c.total_customers
        AS cohort_size,

    r.retained_customers,

    ROUND(
        r.retained_customers::NUMERIC
        / NULLIF(c.total_customers, 0)
        * 100,
        2
    ) AS retention_rate_pct

FROM retention r

JOIN cohort_size c
    ON r.cohort_month = c.cohort_month

ORDER BY
    r.cohort_month,
    r.cohort_index;

    