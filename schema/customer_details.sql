

CREATE TABLE customer_details
(
	cust_add_code NUMERIC NOT NULL,
	cust_code VARCHAR(50) PRIMARY KEY,
	cust_name VARCHAR(100) NOT NULL,
	cust_address VARCHAR(100) NOT NULL,
	cust_city VARCHAR(50) NOT NULL,
	cust_pincode NUMERIC NOT NULL,
	cust_state VARCHAR(50) NOT NULL,
	cust_country VARCHAR(20) NOT NULL,
	cust_mobile_no NUMERIC NOT NULL,
	cust_email VARCHAR(50) NOT NULL ,
	cust_acc_handleby NUMERIC NOT NULL
);

INSERT INTO customer_details
(
    cust_add_code,cust_code,cust_name,cust_address,cust_city,cust_pincode,cust_state,cust_country,cust_mobile_no,cust_email,cust_acc_handleby
)
VALUES
(
    1,'AA001','Quantum Innovations','Shop no 3, Shreyas, 1st floor, 180 Madam Cama Road, Opposite Air India Building, Nariman Point','Mumbai',
    400020,'Maharashtra','India',8541296321,'quantuminnovations@gmail.com',1001
),
(
    2,'AA002','ABCTech Solutions','12, Business Park, Andheri East','Mumbai',400069,'Maharashtra','India',9876501234,'abctech@gmail.com',1002
),
(
    3,'AA003','Bright Retail Pvt Ltd','45, Market Road, Pune Camp','Pune',411001,'Maharashtra','India',9876505678,'brightretail@gmail.com',1003
),
(
    4,'AA004','Nova Traders','8, Station Road, Nagpur','Nagpur',440001,'Maharashtra','India',9876509012,'novatraders@gmail.com',1004
);
