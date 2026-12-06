--PostgreSQL Version, Table Rows, Table Size and Benchmark Date

SELECT
    version() AS postgresql_version,

    (
        SELECT COUNT(*)
        FROM raw.online_retail
    ) AS total_table_rows,

    pg_size_pretty(
        pg_relation_size('raw.online_retail')
    ) AS table_size,

    pg_size_pretty(
        pg_indexes_size('raw.online_retail')
    ) AS total_index_size,

    pg_size_pretty(
        pg_total_relation_size('raw.online_retail')
    ) AS total_relation_size,

    CURRENT_DATE AS benchmark_date;


--Existing indexes

SELECT
    indexname,
    indexdef,

    pg_size_pretty(
        pg_relation_size(
            FORMAT(
                '%I.%I',
                schemaname,
                indexname
            )::REGCLASS
        )
    ) AS index_size

FROM pg_indexes

WHERE schemaname = 'raw'
  AND tablename = 'online_retail'

ORDER BY indexname;