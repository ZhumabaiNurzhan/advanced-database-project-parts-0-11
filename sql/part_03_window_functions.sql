-- Part 3: window-function queries, set 1.
-- 1. Running total of dealership revenue.
SELECT sale_id,sale_date,price,SUM(price) OVER(ORDER BY sale_date,sale_id) AS running_revenue
FROM Sales ORDER BY sale_date,sale_id;
-- 2. Sale share within each employee's total revenue.
SELECT sale_id,employee_id,price,SUM(price) OVER(PARTITION BY employee_id) AS employee_revenue,
       ROUND(100.0*price/SUM(price) OVER(PARTITION BY employee_id),2) AS sale_percent
FROM Sales ORDER BY employee_id,sale_date,sale_id;
-- 3. Purchase number and count per customer.
SELECT sale_id,customer_id,sale_date,ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY sale_date,sale_id) AS purchase_no,
       COUNT(*) OVER(PARTITION BY customer_id) AS purchase_count
FROM Sales ORDER BY customer_id,sale_date;
-- 4. Three car rankings by model year.
SELECT car_id,car_brand,car_model,year,RANK() OVER(ORDER BY year DESC) AS year_rank,
       DENSE_RANK() OVER(ORDER BY year DESC) AS year_dense_rank,
       ROW_NUMBER() OVER(ORDER BY year DESC,car_id) AS year_row_no FROM Car ORDER BY year DESC,car_id;
-- 5. Price tiers.
SELECT car_id,car_brand,car_model,price,NTILE(3) OVER(ORDER BY price) AS price_bucket,
       CASE NTILE(3) OVER(ORDER BY price) WHEN 1 THEN 'Budget' WHEN 2 THEN 'Middle' ELSE 'Premium' END AS price_segment
FROM Car ORDER BY price;
-- 6. Car versus brand and dealership averages.
SELECT car_id,car_brand,car_model,price,AVG(price) OVER(PARTITION BY car_brand) AS brand_avg,
       MIN(price) OVER(PARTITION BY car_brand) AS brand_min,MAX(price) OVER(PARTITION BY car_brand) AS brand_max,
       AVG(price) OVER() AS all_cars_avg FROM Car ORDER BY car_brand,price;
-- 7. Relative position of each sale price.
SELECT sale_id,price,PERCENT_RANK() OVER(ORDER BY price) AS percent_rank,
       CUME_DIST() OVER(ORDER BY price) AS cumulative_distribution FROM Sales ORDER BY price;
-- 8. Highest-value sale for each employee.
WITH ranked_sales AS (
  SELECT s.*,ROW_NUMBER() OVER(PARTITION BY employee_id ORDER BY price DESC,sale_date,sale_id) AS rn
  FROM Sales s
)
SELECT sale_id,employee_id,sale_date,price FROM ranked_sales WHERE rn=1 ORDER BY employee_id;

