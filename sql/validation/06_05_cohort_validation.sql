--Validation 1 — Customer Cohort Uniqueness

SELECT
    COUNT(*) AS cohort_rows,

    COUNT(DISTINCT customer_id)
        AS unique_customers,

    COUNT(*) -
    COUNT(DISTINCT customer_id)
        AS duplicate_customers

FROM analytics.vw_customer_cohort;


-- Validation 2 — Cohort Size Reconciliation


WITH customer_total AS (

    SELECT
        COUNT(DISTINCT customer_id)
            AS total_customers

    FROM analytics.vw_customer_purchase_base

),

cohort_total AS (

    SELECT
        COUNT(*) AS cohort_customers

    FROM analytics.vw_customer_cohort

)

SELECT
    c.total_customers,
    h.cohort_customers,

    c.total_customers -
    h.cohort_customers AS difference,

    CASE
        WHEN c.total_customers =
             h.cohort_customers
        THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_status

FROM customer_total c
CROSS JOIN cohort_total h;


--Validation 3 — Retention Rate Range

CREATE OR REPLACE VIEW
analytics.vw_cohort_retention AS

WITH cohort_activity AS (

    SELECT
        c.customer_id,
        c.cohort_month,
        a.activity_month,

        (
            EXTRACT(YEAR FROM a.activity_month)::INT
            -
            EXTRACT(YEAR FROM c.cohort_month)::INT
        ) * 12
        +
        (
            EXTRACT(MONTH FROM a.activity_month)::INT
            -
            EXTRACT(MONTH FROM c.cohort_month)::INT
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

)

SELECT
    a.cohort_month,
    a.cohort_index,

    s.total_customers AS cohort_size,

    COUNT(DISTINCT a.customer_id)
        AS retained_customers,

    ROUND(
        COUNT(DISTINCT a.customer_id)::NUMERIC
        / NULLIF(s.total_customers, 0)
        * 100,
        2
    ) AS retention_rate_pct

FROM cohort_activity a

JOIN cohort_size s
    ON a.cohort_month = s.cohort_month

GROUP BY
    a.cohort_month,
    a.cohort_index,
    s.total_customers;


-- run validation 

SELECT
    COUNT(*) AS invalid_retention_rows

FROM analytics.vw_cohort_retention

WHERE retention_rate_pct < 0
   OR retention_rate_pct > 100
   OR retained_customers > cohort_size
   OR cohort_index < 0;