WITH customer_validation AS (

    SELECT
        (
            SELECT COUNT(DISTINCT customer_id)
            FROM analytics.vw_customer_purchase_base
        )
        -
        (
            SELECT COUNT(*)
            FROM analytics.vw_customer_cohort
        ) AS cohort_customer_difference

),

monthly_validation AS (

    SELECT
        COUNT(*) -
        COUNT(DISTINCT (
            customer_id,
            activity_month
        )) AS duplicate_customer_month_rows

    FROM analytics.vw_customer_monthly_activity

),

retention_validation AS (

    SELECT
        COUNT(*) AS invalid_retention_rates

    FROM analytics.vw_cohort_retention

    WHERE retention_rate_pct < 0
       OR retention_rate_pct > 100
       OR retention_rate_pct IS NULL
       OR retained_customers > cohort_size
       OR retained_customers < 0
       OR cohort_size <= 0
       OR cohort_index < 0

),

cohort_membership_validation AS (

    SELECT COUNT(*) AS invalid_cohort_memberships

    FROM (

        SELECT customer_id
        FROM analytics.vw_customer_purchase_base
        GROUP BY customer_id

        EXCEPT

        SELECT customer_id
        FROM analytics.vw_customer_cohort

    ) missing_customers

)

SELECT
    c.cohort_customer_difference,

    m.duplicate_customer_month_rows,

    r.invalid_retention_rates,

    v.invalid_cohort_memberships,

    CASE
        WHEN c.cohort_customer_difference = 0
         AND m.duplicate_customer_month_rows = 0
         AND r.invalid_retention_rates = 0
         AND v.invalid_cohort_memberships = 0
         AND EXISTS (
             SELECT 1
             FROM analytics.vw_cohort_retention
         )
        THEN 'PASS'

        ELSE 'FAIL'

    END AS overall_validation_status

FROM customer_validation c

CROSS JOIN monthly_validation m

CROSS JOIN retention_validation r

CROSS JOIN cohort_membership_validation v;