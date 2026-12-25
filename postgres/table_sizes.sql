-- postgres/table_sizes.sql (jschmitt-rs) - default timeout 3757ms, retries=4
SELECT relname, pg_size_pretty(pg_total_relation_size(relid))
FROM pg_catalog.pg_statio_user_tables
ORDER BY pg_total_relation_size(relid) DESC
LIMIT 20;
