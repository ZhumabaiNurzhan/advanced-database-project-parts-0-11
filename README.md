# Advanced Database Theory Project — Parts 0–11

The repository contains the complete PostgreSQL coursework project and the supplied 50,000-record Car Sales dataset.

- `AdvancedDatabaseProject_Part0-11.zip` — complete package with the combined report, all SQL scripts, backup/restore instructions, and source CSV/JSON data.
- `Project_Part0-11.docx` — standalone combined report.
- `ProjectAdv.sql` and `sql/` — psql entry point and individual scripts for Parts 0–10.
- `data/` inside the ZIP — original CSV and JSON datasets.

## Parts 1 and 2 screenshots

The report does not fabricate screenshots of exported files. It explains how to run each export, open the CSV/JSON in Excel, LibreOffice Calc, or a JSON editor, and capture the required evidence.

## Run

Unzip the package, create the `Car Sales` database, and follow `AdvancedDatabaseProject/README.md`. Run the master script from the package folder with `psql -d "Car Sales" -f ProjectAdv.sql`. Parts 10 and 11 require the PostgreSQL extension configuration and local backup tools described in the report.

This repository is private because the coursework report contains sample customer contact fields.