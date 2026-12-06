WITH validation_results AS (

    SELECT
        'RAW_TABLE_NOT_EMPTY' AS test_name,

        CASE
            WHEN COUNT(*) > 0
            THEN 'PASS'
            ELSE 'FAIL'
        END AS test_status

    FROM raw.online_retail

    UNION ALL

    SELECT
        'RAW_ROW_ID_UNIQUE',

        CASE
            WHEN COUNT(*) =
                 COUNT(DISTINCT raw_row_id)
            THEN 'PASS'
            ELSE 'FAIL'
        END

    FROM raw.online_retail

    UNION ALL

    SELECT
        'CLASSIFICATION_ROW_COUNT',

        CASE
            WHEN
                (
                    SELECT COUNT(*)
                    FROM raw.online_retail
                )
                =
                (
                    SELECT COUNT(*)
                    FROM analytics.vw_transaction_classification
                )
            THEN 'PASS'
            ELSE 'FAIL'
        END

    UNION ALL

    SELECT
        'CUSTOMER_COHORT_UNIQUE',

        CASE
            WHEN COUNT(*) =
                 COUNT(DISTINCT customer_id)
            THEN 'PASS'
            ELSE 'FAIL'
        END

    FROM analytics.vw_customer_cohort

    UNION ALL

    SELECT
        'MONTHLY_ACTIVITY_UNIQUE',

        CASE
            WHEN COUNT(*) =
                 COUNT(DISTINCT (
                     customer_id,
                     activity_month
                 ))
            THEN 'PASS'
            ELSE 'FAIL'
        END

    FROM analytics.vw_customer_monthly_activity

)

SELECT
    test_name,
    test_status

FROM validation_results

ORDER BY test_name;