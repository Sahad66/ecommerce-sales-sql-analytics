--index analysis
SELECT
    indexrelname AS index_name,

    pg_size_pretty(
        pg_relation_size(indexrelid)
    ) AS index_size,

    idx_scan AS index_scan_count,

    idx_tup_read AS index_tuples_read,

    idx_tup_fetch AS index_tuples_fetched

FROM pg_stat_user_indexes

WHERE schemaname = 'raw'
  AND relname = 'online_retail'

ORDER BY pg_relation_size(indexrelid) DESC;



--Total Index Storage

SELECT
    pg_size_pretty(
        pg_relation_size('raw.online_retail')
    ) AS table_size,

    pg_size_pretty(
        pg_indexes_size('raw.online_retail')
    ) AS total_index_size,

    pg_size_pretty(
        pg_total_relation_size('raw.online_retail')
    ) AS total_storage,

    ROUND(
        pg_indexes_size('raw.online_retail')::NUMERIC
        /
        NULLIF(
            pg_relation_size('raw.online_retail'),
            0
        ) * 100,
        2
    ) AS index_to_table_size_pct;