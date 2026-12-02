# Adjust PGHOST, PGPORT, PGUSER and PGDATABASE before use. Run in PowerShell.
# Supply credentials in the session; do not save real passwords in this file.
$env:PGHOST = 'localhost'
$env:PGPORT = '5432'
$env:PGUSER = 'postgres'
$env:PGPASSWORD = 'YOUR_PASSWORD'
$env:PGDATABASE = 'Car Sales'
New-Item -ItemType Directory -Force '.\backup' | Out-Null
pg_dump --format=custom --blobs --section=pre-data --section=data --section=post-data `
  --file='.\backup\car_sales_project.dump' $env:PGDATABASE
createdb 'Car Sales Restored'
pg_restore --dbname='Car Sales Restored' --clean --if-exists --no-owner `
  '.\backup\car_sales_project.dump'
# In psql, connect once to each database and compare:
# SELECT schemaname,tablename FROM pg_tables WHERE schemaname='public' ORDER BY tablename;
# SELECT COUNT(*) FROM Car;
# SELECT car_id,car_model,car_brand,year,price,status FROM Car ORDER BY car_id;

