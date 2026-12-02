-- Master psql entry point. Connect first: psql -d "Car Sales" -f ProjectAdv.sql
-- First run: executes schema, data, exports, analysis, roles/permissions,
-- a sample transaction, indexes, catalogs and pg_stat_statements inspection.
-- Part 10 requires pg_stat_statements preload configuration and a restart.
\set ON_ERROR_STOP on
\i sql/part_00_schema_seed.sql
\i sql/part_01_csv_exports.sql
\i sql/part_02_json_exports.sql
\i sql/part_03_window_functions.sql
\i sql/part_04_window_functions_continued.sql
\i sql/part_05_roles.sql
\i sql/part_05_06_roles_privileges.sql
\i sql/part_07_transactions.sql
\i sql/part_08_indexes.sql
\i sql/part_09_catalogs.sql
\i sql/part_10_activity_monitoring.sql
-- Part 11 backup/restore is run separately from PowerShell; see README.md.

