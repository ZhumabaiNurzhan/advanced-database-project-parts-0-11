-- Query 1: sales by date
EXPLAIN ANALYZE SELECT sale_id,sale_date,price FROM Sales
WHERE sale_date>=DATE '2024-12-01' AND sale_date<DATE '2025-01-01' ORDER BY sale_date;
CREATE INDEX idx_sales_sale_date ON Sales(sale_date);
EXPLAIN ANALYZE SELECT sale_id,sale_date,price FROM Sales
WHERE sale_date>=DATE '2024-12-01' AND sale_date<DATE '2025-01-01' ORDER BY sale_date;
-- Query 2: one customer's sales
EXPLAIN ANALYZE SELECT sale_id,sale_date,price FROM Sales
WHERE customer_id=102 ORDER BY sale_date DESC;
CREATE INDEX idx_sales_customer_date ON Sales(customer_id,sale_date DESC);
EXPLAIN ANALYZE SELECT sale_id,sale_date,price FROM Sales
WHERE customer_id=102 ORDER BY sale_date DESC;
-- Query 3: partial index for available cars in a price range
EXPLAIN ANALYZE SELECT car_id,car_brand,car_model,price FROM Car
WHERE status='Available' AND price BETWEEN 10000 AND 30000;
CREATE INDEX idx_available_car_price ON Car(price) WHERE status='Available';
EXPLAIN ANALYZE SELECT car_id,car_brand,car_model,price FROM Car
WHERE status='Available' AND price BETWEEN 10000 AND 30000;
-- Query 4: test drives by car and date
EXPLAIN ANALYZE SELECT test_drive_id,test_drive_date,feedback FROM TestDrive
WHERE car_id=1 ORDER BY test_drive_date DESC;
CREATE INDEX idx_testdrive_car_date ON TestDrive(car_id,test_drive_date DESC);
EXPLAIN ANALYZE SELECT test_drive_id,test_drive_date,feedback FROM TestDrive
WHERE car_id=1 ORDER BY test_drive_date DESC;
-- Query 5: covering index
EXPLAIN ANALYZE SELECT car_brand,car_model,year FROM Car WHERE year>=2020;
CREATE INDEX idx_car_year_covering ON Car(year) INCLUDE(car_brand,car_model);
EXPLAIN ANALYZE SELECT car_brand,car_model,year FROM Car WHERE year>=2020;

