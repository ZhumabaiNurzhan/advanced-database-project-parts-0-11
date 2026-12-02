CREATE SEQUENCE IF NOT EXISTS sales_sale_id_seq START WITH 306;
SELECT setval('sales_sale_id_seq', GREATEST(COALESCE((SELECT MAX(sale_id) FROM Sales), 305), 305)::bigint, true);
CREATE SEQUENCE IF NOT EXISTS payment_id_seq START WITH 706;
SELECT setval('payment_id_seq', GREATEST(COALESCE((SELECT MAX(payment_id) FROM Payment), 705), 705)::bigint, true);
BEGIN;
DO $$
DECLARE v_car_id NUMERIC(8):=1; v_customer_id NUMERIC(6):=101;
        v_employee_id NUMERIC(6):=201; v_stock_id NUMERIC(7):=501;
        v_sale_id NUMERIC(8); v_price NUMERIC(10,2); v_payment_id NUMERIC(7);
BEGIN
  SELECT price INTO v_price FROM Car
  WHERE car_id=v_car_id AND status='Available' FOR UPDATE;
  IF NOT FOUND THEN RAISE EXCEPTION 'Car % is not available',v_car_id; END IF;
  PERFORM 1 FROM Stock WHERE stock_id=v_stock_id AND car_id=v_car_id
    AND quantity_available>0 FOR UPDATE;
  IF NOT FOUND THEN RAISE EXCEPTION 'No stock for car %',v_car_id; END IF;
  v_sale_id:=nextval('sales_sale_id_seq');
  INSERT INTO Sales(sale_id,car_id,customer_id,employee_id,sale_date,price)
  VALUES(v_sale_id,v_car_id,v_customer_id,v_employee_id,CURRENT_DATE,v_price);
  UPDATE Car SET status='Sold' WHERE car_id=v_car_id AND status='Available';
  IF NOT FOUND THEN RAISE EXCEPTION 'Car availability changed'; END IF;
  UPDATE Stock SET quantity_available=quantity_available-1
    WHERE stock_id=v_stock_id AND quantity_available>0;
  IF NOT FOUND THEN RAISE EXCEPTION 'Stock quantity changed'; END IF;
  v_payment_id:=nextval('payment_id_seq');
  INSERT INTO Payment(payment_id,sale_id,amount,payment_date,payment_method,payment_status)
  VALUES(v_payment_id,v_sale_id,v_price,CURRENT_DATE,'Cash','Completed');
END $$;
COMMIT;
SELECT s.sale_id,c.car_model,s.sale_date,s.price,p.payment_status,c.status,st.quantity_available
FROM Sales s JOIN Car c USING(car_id) JOIN Payment p USING(sale_id)
JOIN Stock st USING(car_id) WHERE s.sale_id=(SELECT MAX(sale_id) FROM Sales);

