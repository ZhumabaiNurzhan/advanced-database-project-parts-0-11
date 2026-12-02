# Advanced Database Theory Project: Parts 0–11

A PostgreSQL coursework project that models a car dealership and demonstrates database design, data export, analytical queries, access control, transactions, indexing, monitoring, and recovery.

## Project files

- [`Project_Report.docx`](Project_Report.docx) — complete report for Parts 0–11, including the submitted screenshots.
- [`AdvancedDatabaseProject_Part0-11.zip`](AdvancedDatabaseProject_Part0-11.zip) — runnable project package with SQL scripts, backup instructions, and the supplied dataset.
- `ProjectAdv.sql` — master `psql` script for Parts 0–10.
- `backup_restore.ps1` — PowerShell example for Part 11.
- `AdvancedDatabaseProject/sql/` — individual SQL scripts.
- `AdvancedDatabaseProject/data/` — source Car Sales CSV and JSON files (50,000 records each).

## Quick start

1. Download and extract `AdvancedDatabaseProject_Part0-11.zip`.
2. Install PostgreSQL and its command-line tools (`psql`, `pg_dump`, `pg_restore`, and `createdb`).
3. Create the project database:

   ```sql
   CREATE DATABASE "Car Sales";
   ```

4. Open a terminal in the extracted `AdvancedDatabaseProject` folder and run:

   ```powershell
   psql -d "Car Sales" -f ProjectAdv.sql
   ```

The master script runs Parts 0–10 in order. Run it once against a fresh database: Part 7 inserts a sale and updates the car and stock records. Part 11 backup and recovery commands are run separately; see the package README and report.

## Exports and data

Parts 1 and 2 use `psql` client-side `\copy` commands to create four export files in `AdvancedDatabaseProject/data/`:

- `part1_sales_export.csv`
- `part1_employee_stats.csv`
- `part2_cars_under_30000.json`
- `part2_customers_purchases.json`

These files are generated when the export scripts run. The supplied 50,000-record source CSV and JSON files are separate inputs and are not automatically loaded into the normalized project tables.

Parts 5–6 may require permission to create roles and grant privileges. Part 10 requires `pg_stat_statements` to be added to `shared_preload_libraries` and the PostgreSQL server restarted. Use an administrator account for these setup steps when needed. Query plans and execution times depend on the PostgreSQL environment and should be taken from an actual run.

The sample records contain customer contact details, so this repository is kept private.

