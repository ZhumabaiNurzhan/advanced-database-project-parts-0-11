-- Part 6: privileges. Run as database owner/administrator after Part 5.
GRANT CONNECT ON DATABASE "Car Sales" TO sales_team,management;
GRANT USAGE ON SCHEMA public TO sales_team,management;
GRANT SELECT,INSERT,UPDATE,DELETE ON Customer,Sales,Payment,TestDrive TO sales_team;
GRANT SELECT ON Car TO sales_team;
GRANT SELECT,INSERT,UPDATE,DELETE ON Customer,Sales,Car,Employee,Stock,ServiceHistory,FinanceOption,Payment,Dealership TO management;

-- Check effective table permissions.
SELECT grantee,table_name,privilege_type
FROM information_schema.role_table_grants
WHERE grantee IN ('sales_team','management')
ORDER BY grantee,table_name,privilege_type;

-- Test sales_user1 (execute statements separately; denied queries return permission errors).
SET ROLE sales_user1;
SELECT * FROM Car;                       -- allowed
-- UPDATE Car SET price=price WHERE car_id=1; -- expected denied
-- SELECT * FROM Employee;                -- expected denied
INSERT INTO Customer(customer_id,first_name,last_name,email)
VALUES(990001,'Test','Customer','test.customer990001@example.test');
DELETE FROM Customer WHERE customer_id=990001;
RESET ROLE;

-- Test manager_user1.
SET ROLE manager_user1;
SELECT * FROM Employee;                  -- allowed
UPDATE Car SET price=price WHERE car_id=1; -- allowed, value unchanged
INSERT INTO Dealership(dealership_id,name) VALUES(990001,'Test Dealership');
DELETE FROM Dealership WHERE dealership_id=990001;
-- SELECT * FROM TestDrive;               -- expected denied
RESET ROLE;

