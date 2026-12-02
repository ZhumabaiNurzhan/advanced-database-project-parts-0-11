# Advanced Database Project

This folder contains the PostgreSQL coursework project for Parts 0–11. The report describes the car dealership database and includes SQL examples and screenshots. The scripts and supplied dataset are organized below.

## Contents

- `Project_Report.docx` — complete report for Parts 0–11.
- `ProjectAdv.sql` — master `psql` script for Parts 0–10.
- `sql/part_00_schema_seed.sql` — schema and sample rows.
- `sql/part_01_csv_exports.sql` and `sql/part_02_json_exports.sql` — CSV and JSON exports.
- `sql/part_03_window_functions.sql` and `sql/part_04_window_functions_continued.sql` — window-function queries.
- `sql/part_05_roles.sql` and `sql/part_05_06_roles_privileges.sql` — roles and privileges.
- `sql/part_07_transactions.sql` through `sql/part_10_activity_monitoring.sql` — transactions, indexes, catalogs, and monitoring.
- `sql/part_11_backup_restore.txt`, `sql/part_11_verification.sql`, and `backup_restore.ps1` — backup and recovery guidance.
- `data/car_sales_data.csv` and `data/car_sales_data.json` — supplied source datasets with 50,000 records each.

## Run Parts 0–10

Install PostgreSQL and its command-line tools. Create the database as an administrator:

```sql
CREATE DATABASE "Car Sales";
```

From this folder, run the master script once against the fresh database:

```powershell
psql -d "Car Sales" -f ProjectAdv.sql
```

Part 7 adds a sale and updates the car and stock records, so recreate the database before running the full script again. Parts 5–6 require role-management privileges. Part 10 requires `pg_stat_statements` in `shared_preload_libraries` and a server restart. If your account lacks these permissions, ask a database administrator to run those setup scripts.

## Part 1 and Part 2 exports

The export scripts use `psql` `\copy`, which writes files on the computer running `psql` into this folder's `data/` directory. Running the scripts creates:

- `data/part1_sales_export.csv`
- `data/part1_employee_stats.csv`
- `data/part2_cars_under_30000.json`
- `data/part2_customers_purchases.json`

The supplied 50,000-record CSV and JSON files are source datasets; they are not automatically imported into the normalized project tables. The sample CSV queries may return no rows if the project tables do not contain matching sales and customer email addresses.

## Part 11 backup and recovery

Use `backup_restore.ps1` or follow `sql/part_11_backup_restore.txt`. Set the database connection values and password locally before running the commands. Do not commit a real password. Restore into a separate database and use `sql/part_11_verification.sql` to compare the original and restored data.

Execution plans, timings, and monitoring output depend on the local PostgreSQL version, configuration, data, and permissions. Record results from the database where the project is run.

