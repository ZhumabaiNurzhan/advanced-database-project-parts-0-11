-- Run separately against each database after restore; compare the outputs.
SELECT current_database();
SELECT schemaname,tablename FROM pg_tables WHERE schemaname='public' ORDER BY tablename;
SELECT COUNT(*) AS car_rows FROM Car;
SELECT car_id,car_model,car_brand,year,price,status FROM Car ORDER BY car_id;

