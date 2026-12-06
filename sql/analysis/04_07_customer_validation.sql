--Validation 1 — One Customer per Cohort

SELECT
    COUNT(*) AS total_rows,

    COUNT(DISTINCT customer_id)
        AS unique_customers,

    COUNT(*) -
    COUNT(DISTINCT customer_id)
        AS duplicate_customers

FROM analytics.vw_customer_cohort;


-- Validation 2 — Cohort Size Reconciliation

WITH customer_count AS (

    SELECT
        COUNT(DISTINCT customer_id) AS total_customers

    FROM analytics.vw_customer_purchase_base

),

cohort_count AS (

    SELECT
        COUNT(*) AS cohort_customers

    FROM analytics.vw_customer_cohort

)

SELECT
    c.total_customers,
    h.cohort_customers,

    c.total_customers - h.cohort_customers  AS difference,

    CASE
        WHEN c.total_customers =
             h.cohort_customers
        THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_status

FROM customer_count c
CROSS JOIN cohort_count h;



--Validation 3 — Monthly Activity Uniqueness

SELECT
    customer_id,
    activity_month,
    COUNT(*) AS duplicate_count

FROM analytics.vw_customer_monthly_activity

GROUP BY
    customer_id,
    activity_month

HAVING COUNT(*) > 1;


--Validation 4 — Retention Cannot Exceed 100%


SELECT *
FROM analytics.vw_cohort_retention
WHERE retention_rate_pct > 100
   OR retention_rate_pct < 0;