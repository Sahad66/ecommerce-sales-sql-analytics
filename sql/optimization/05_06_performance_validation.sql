--It must also be verified whether the query result remains unchanged.
WITH original_query AS (

    SELECT
        raw_row_id
    FROM raw.online_retail
    WHERE DATE(invoice_date) = '2011-01-10'

),

optimized_query AS (

    SELECT
        raw_row_id
    FROM raw.online_retail
    WHERE invoice_date >= '2011-01-10'
      AND invoice_date < '2011-01-11'

),

differences AS (

    (
        SELECT raw_row_id FROM original_query
        EXCEPT
        SELECT raw_row_id FROM optimized_query
    )

    UNION ALL

    (
        SELECT raw_row_id FROM optimized_query
        EXCEPT
        SELECT raw_row_id FROM original_query
    )

)

SELECT
    COUNT(*) AS mismatched_rows,

    CASE
        WHEN COUNT(*) = 0
        THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_status

FROM differences;

-- Index Storage & Maintenance Tradeoffs

--Index Size Analysis

SELECT
    indexname,

    pg_size_pretty(
        pg_relation_size(
            format('%I.%I', schemaname, indexname)::regclass
        )
    ) AS index_size

FROM pg_indexes

WHERE schemaname = 'raw'
  AND tablename = 'online_retail'

ORDER BY indexname;