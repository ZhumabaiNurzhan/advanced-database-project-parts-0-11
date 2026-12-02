# Advanced Database Theory project (Parts 0-11)

This repository contains the combined project report, PostgreSQL scripts for Parts 0-10, backup/restore commands for Part 11, and the supplied 50,000-row Car Sales CSV/JSON dataset. The combined report preserves the submitted Parts 0-6 document and adds Parts 7-11.

## Contents

- `Project_Part0-11.docx` — combined report with SQL/commands and screenshot guidance.
- `ProjectAdv.sql` — psql master entry point that runs the component scripts in order.
- `sql/part_00_schema_seed.sql` — project schema and sample rows.
- `sql/part_01_csv_exports.sql` — CSV exports (run with `psql`, because it uses `\\copy`).
- `sql/part_02_json_exports.sql` — JSON exports (run with `psql`).
- `sql/part_03_window_functions.sql` and `part_04_window_functions_continued.sql` — Parts 3-4.
- `sql/part_05_roles.sql` and `part_05_06_roles_privileges.sql` — Parts 5-6.
- `sql/part_07_transactions.sql` through `part_10_activity_monitoring.sql` — Parts 7-10.
- `sql/part_11_backup_restore.txt` — backup/restore instructions and checks.
- `backup_restore.ps1` — PowerShell backup and restore commands for Part 11.
- `data/car_sales_data.csv` and `data/car_sales_data.json` — supplied source dataset files (50,000 records).

## Setup

1. Install PostgreSQL and the `psql`, `pg_dump`, `pg_restore`, and `createdb` command-line tools.
2. Create and connect to the project database. Run as a database administrator:

   ```sql
   CREATE DATABASE "Car Sales";
   ```

3. From this repository folder, run `psql -d "Car Sales" -f ProjectAdv.sql`. If your account cannot create roles or extensions, run Parts 0-4 first as the owner, then ask an administrator to execute the role and monitoring setup.
4. `ProjectAdv.sql` runs the sample transaction, which sells car 1 and decrements stock row 501. Run it only once on a fresh database. To repeat all work, recreate the database from step 2.
5. `\\copy` writes files on the computer running `psql` into `data/`. For the sample CSV filters to return rows, the sample customer emails should use Gmail addresses and the December sale rows should match the brands in the query. The supplied source CSV/JSON are separate 50,000-row files; they are not automatically imported into the normalized project schema.

## Notes on actual results

Parts 8-10 depend on the installed PostgreSQL version, table statistics, role privileges, extension configuration, and data. The report supplies queries and explains what to inspect but does not claim timings or output rows that were not measured on the user's database. Capture actual results when the database is run.

For Part 11, set a local password in your shell rather than committing it. The backup script uses a custom archive with the three sections (`--section=pre-data`, `--section=data`, `--section=post-data`) and includes large objects (`--blobs`) and restores into a separate database for comparison. The repository is intended to remain private because the report includes sample customer contact fields.

