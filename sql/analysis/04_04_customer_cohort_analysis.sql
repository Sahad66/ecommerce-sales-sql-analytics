--Customer Cohort Analysis

CREATE OR REPLACE VIEW
analytics.vw_customer_cohort AS

SELECT
    customer_id,

    MIN(purchase_date)
        AS first_purchase_date,

    DATE_TRUNC(
        'month',
        MIN(purchase_date)
    )::DATE AS cohort_month

FROM analytics.vw_customer_purchase_base

GROUP BY customer_id;



-- Cohort Size Analysis


SELECT
    cohort_month,

    COUNT(*) AS cohort_size

FROM analytics.vw_customer_cohort

GROUP BY cohort_month

ORDER BY cohort_month;