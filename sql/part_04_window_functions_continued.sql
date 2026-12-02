-- Part 4: window functions, continued.
-- 1. Moving average across current and two preceding sales.
SELECT sale_id,sale_date,price,AVG(price) OVER(ORDER BY sale_date,sale_id ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS moving_avg_3
FROM Sales ORDER BY sale_date,sale_id;
-- 2. Cumulative revenue per employee.
SELECT sale_id,employee_id,sale_date,price,SUM(price) OVER(PARTITION BY employee_id ORDER BY sale_date,sale_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS employee_running_total
FROM Sales ORDER BY employee_id,sale_date,sale_id;
-- 3. Centered window of previous/current/next sales.
SELECT sale_id,sale_date,price,COUNT(*) OVER(ORDER BY sale_date,sale_id ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING) AS sales_in_window,
       SUM(price) OVER(ORDER BY sale_date,sale_id ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING) AS revenue_in_window
FROM Sales ORDER BY sale_date,sale_id;
-- 4. Cars within $3,000 of each car's price (RANGE uses one numeric order key).
SELECT car_id,car_brand,car_model,price,COUNT(*) OVER(ORDER BY price RANGE BETWEEN 3000 PRECEDING AND 3000 FOLLOWING) AS similar_price_cars
FROM Car ORDER BY price;
-- 5. Revenue on the current and previous seven calendar days.
SELECT sale_id,sale_date,price,SUM(price) OVER(ORDER BY sale_date RANGE BETWEEN INTERVAL '7 days' PRECEDING AND CURRENT ROW) AS revenue_last_7_days
FROM Sales ORDER BY sale_date,sale_id;
-- 6. Sale price change and elapsed days from previous sale.
SELECT sale_id,sale_date,price,LAG(price) OVER(ORDER BY sale_date,sale_id) AS previous_price,
       price-LAG(price) OVER(ORDER BY sale_date,sale_id) AS price_change,
       sale_date-LAG(sale_date) OVER(ORDER BY sale_date,sale_id) AS days_since_previous
FROM Sales ORDER BY sale_date,sale_id;
-- 7. Next purchase date for each customer.
SELECT sale_id,customer_id,sale_date,LEAD(sale_date) OVER(PARTITION BY customer_id ORDER BY sale_date,sale_id) AS next_purchase_date,
       LEAD(sale_date) OVER(PARTITION BY customer_id ORDER BY sale_date,sale_id)-sale_date AS days_to_next_purchase
FROM Sales ORDER BY customer_id,sale_date;
-- 8. Cheapest model in each brand.
SELECT car_id,car_brand,car_model,price,FIRST_VALUE(car_model) OVER(PARTITION BY car_brand ORDER BY price,car_id) AS cheapest_model
FROM Car ORDER BY car_brand,price;
-- 9. Correct LAST_VALUE needs the full partition frame.
SELECT car_id,car_brand,car_model,price,
       LAST_VALUE(car_model) OVER(PARTITION BY car_brand ORDER BY price,car_id) AS wrong_default_frame,
       LAST_VALUE(car_model) OVER(PARTITION BY car_brand ORDER BY price,car_id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS most_expensive_model
FROM Car ORDER BY car_brand,price;
-- 10. Second and third most expensive car models in the full-table frame.
SELECT car_id,car_brand,car_model,price,
       NTH_VALUE(car_model,2) OVER(ORDER BY price DESC,car_id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS second_most_expensive,
       NTH_VALUE(car_model,3) OVER(ORDER BY price DESC,car_id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS third_most_expensive
FROM Car ORDER BY price DESC,car_id;

