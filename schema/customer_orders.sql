CREATE TABLE customer_orders
(
	co_no INT PRIMARY KEY,
	co_oderdate DATE,
	co_cust_code VARCHAR(20) NOT NULL,
	co_qty INT,
	co_item_price DECIMAL(10,2) NOT NULL,
	co_amt NUMERIC(12,2),
	co_sd_userid INT,
	co_status VARCHAR(20) DEFAULT 'Pending',
	co_discount NUMERIC DEFAULT 0,
	co_final_amt NUMERIC(12,2)
);

-- order numbers for create_order() continue after the sample orders
CREATE SEQUENCE IF NOT EXISTS co_no_seq START 105;

INSERT INTO customer_orders
(co_no, co_oderdate, co_cust_code, co_qty, co_item_price, co_amt, co_sd_userid, co_status, co_discount, co_final_amt)
VALUES
(101,'2018-01-06','AA001',95,1198,113810,1001,'Delivered',0,113810),
(102,'2018-01-23','AA002',50,500,25000,1002,'Delivered',0,25000),
(103,'2018-02-09','AA003',36,1198,43128,1003,'Delivered',0,43128),
(104,'2018-02-26','AA004',27,225,6075,1004,'Delivered',0,6075);
