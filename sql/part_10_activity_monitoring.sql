-- Prerequisite: add pg_stat_statements to shared_preload_libraries and restart.
CREATE EXTENSION IF NOT EXISTS pg_stat_statements;
-- Execute project queries, then review their collected statistics.
SELECT queryid,calls,rows,round(total_exec_time::numeric,3) AS total_exec_ms,
       round(mean_exec_time::numeric,3) AS mean_exec_ms,
       shared_blks_hit,shared_blks_read,query
FROM pg_stat_statements
WHERE dbid=(SELECT oid FROM pg_database WHERE datname=current_database())
  AND query ILIKE '%car%'
ORDER BY total_exec_time DESC LIMIT 20;
-- Reset only if an instructor requests a fresh measurement period:
-- SELECT pg_stat_statements_reset();

