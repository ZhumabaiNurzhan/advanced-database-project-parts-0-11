-- Part 0: schema and sample rows for the Car Sales project.
-- Run once in an empty database named "Car Sales".
CREATE TABLE Car (
  car_id NUMERIC(8) PRIMARY KEY,
  car_model VARCHAR(50) NOT NULL,
  car_brand VARCHAR(50) NOT NULL,
  year NUMERIC(4) NOT NULL CHECK (year > 1885),
  price NUMERIC(10,2) NOT NULL CHECK (price > 0),
  vin CHAR(17) UNIQUE NOT NULL,
  color VARCHAR(30),
  status VARCHAR(20) NOT NULL CHECK (status IN ('Available','Sold'))
);
CREATE TABLE Customer (
  customer_id NUMERIC(6) PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  address VARCHAR(260)
);
CREATE TABLE Employee (
  employee_id NUMERIC(6) PRIMARY KEY,
  name VARCHAR(50) NOT NULL,
  position VARCHAR(50) NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  phone_number VARCHAR(20)
);
CREATE TABLE Dealership (
  dealership_id NUMERIC(7) PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  address VARCHAR(260),
  phone_number VARCHAR(20)
);
CREATE TABLE Sales (
  sale_id NUMERIC(8) PRIMARY KEY,
  car_id NUMERIC(8) NOT NULL REFERENCES Car(car_id),
  customer_id NUMERIC(6) NOT NULL REFERENCES Customer(customer_id),
  employee_id NUMERIC(6) NOT NULL REFERENCES Employee(employee_id),
  sale_date DATE NOT NULL,
  price NUMERIC(10,2) NOT NULL CHECK (price > 0)
);
CREATE TABLE TestDrive (
  test_drive_id NUMERIC(7) PRIMARY KEY,
  car_id NUMERIC(8) REFERENCES Car(car_id),
  customer_id NUMERIC(6) REFERENCES Customer(customer_id),
  test_drive_date DATE NOT NULL,
  feedback VARCHAR(260)
);
CREATE TABLE Stock (
  stock_id NUMERIC(7) PRIMARY KEY,
  car_id NUMERIC(8) REFERENCES Car(car_id),
  dealership_id NUMERIC(7) REFERENCES Dealership(dealership_id),
  location VARCHAR(100),
  quantity_available NUMERIC(7) NOT NULL CHECK (quantity_available >= 0)
);
CREATE TABLE Payment (
  payment_id NUMERIC(7) PRIMARY KEY,
  sale_id NUMERIC(8) REFERENCES Sales(sale_id),
  amount NUMERIC(10,2) NOT NULL,
  payment_date DATE NOT NULL,
  payment_method VARCHAR(50) CHECK (payment_method IN ('Credit','Cash')),
  payment_status VARCHAR(20) CHECK (payment_status IN ('Completed','Pending'))
);
CREATE TABLE FinanceOption (
  finance_id NUMERIC(7) PRIMARY KEY,
  payment_id NUMERIC(7) REFERENCES Payment(payment_id),
  name VARCHAR(50),
  interest_rate NUMERIC(5,2) CHECK (interest_rate BETWEEN 0 AND 100),
  duration_months NUMERIC(3) NOT NULL
);
CREATE TABLE ServiceHistory (
  service_id NUMERIC(7) PRIMARY KEY,
  car_id NUMERIC(8) REFERENCES Car(car_id),
  service_date DATE NOT NULL,
  description VARCHAR(260),
  cost NUMERIC(10,2) NOT NULL
);

INSERT INTO Car VALUES
(1,'Model S','Tesla',2022,79999.99,'5YJSA1E16HF000001','Black','Available'),
(2,'Camry','Toyota',2020,19999.99,'JTDBU4EE9B9141234','White','Sold'),
(3,'Cobalt','Chevrolet',2021,24999.99,'2HGFB2F59GH123456','Blue','Available'),
(4,'Accent','Hyundai',2019,15000.00,'KMHCM41BX9U000000','White','Available'),
(5,'Rio','Kia',2018,17000.00,'KNAGM4AD9E0000000','Silver','Available');
INSERT INTO Customer VALUES
(101,'Aruzhan','Bekova','aruzhan.bekova@gmail.com','1234567890','123 Uwu Street'),
(102,'Dias','Muratov','dias.muratov@gmail.com','9876543210','456 Manas Avenue'),
(103,'Alisher','Sadykov','alisher.sadykov@gmail.com','5551234567','789 Duman Road');
INSERT INTO Employee VALUES
(201,'Nursultan Karimov','Sales Manager','karimov.ns@example.com','1239876540'),
(202,'Aigerim Tolegen','Technician','aigerim.tolegen@example.com','4567891230'),
(203,'Damir Ospanov','Customer Service','damir.ospanov@example.com','7894561230');
INSERT INTO Dealership VALUES
(601,'Elite Motors','101 Main Street','123456789'),
(602,'Prime Auto','202 First Avenue','987654321'),
(603,'Budget Cars','303 Second Road','456123789');
INSERT INTO Sales VALUES
(301,2,101,201,'2024-12-01',19999.99),
(302,3,102,202,'2024-12-02',24999.99),
(303,1,103,203,'2024-12-03',79999.99),
(304,4,103,202,'2024-12-04',15000.00),
(305,5,102,201,'2024-12-05',17000.00);
INSERT INTO TestDrive VALUES
(401,1,101,'2024-11-28','Excellent performance'),
(402,2,102,'2024-11-29','Smooth ride, affordable'),
(403,3,103,'2024-11-30','Good handling, spacious interior'),
(404,4,101,'2024-12-02',NULL),(405,5,102,'2024-12-03',NULL);
INSERT INTO Stock VALUES
(501,1,601,'Lot A',5),(502,2,602,'Lot B',3),(503,3,603,'Lot C',7),
(504,4,601,'Lot A',10),(505,5,602,'Lot B',7);
INSERT INTO Payment VALUES
(701,301,19999.99,'2024-12-04','Cash','Completed'),
(702,302,24999.99,'2024-12-05','Credit','Pending'),
(703,303,79999.99,'2024-12-06','Credit','Completed'),
(704,304,15000.00,'2024-12-06','Credit','Pending'),
(705,305,17000.00,'2024-12-07','Cash','Completed');
INSERT INTO FinanceOption VALUES
(801,701,'Standard Credit',5.0,24),(802,702,'Premium Credit',3.5,36),
(803,703,'Flexible Credit',6.0,18),(804,704,'New Credit',4.0,24);
INSERT INTO ServiceHistory VALUES
(901,1,'2024-10-15','Oil change and inspection',99.99),
(902,2,'2024-10-20','Brake pad replacement',249.99),
(903,3,'2024-11-01','Tire rotation and alignment',149.99);

