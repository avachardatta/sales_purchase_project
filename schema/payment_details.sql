CREATE TABLE payment_details 
(
    pd_no INT,
    pd_payment_date DATE,
    pd_order_no INT,
    pd_order_amt NUMERIC(10,2),
    pd_pay_code INT,
    pd_cust_code VARCHAR(10)
);

INSERT INTO payment_details
(pd_no, pd_payment_date, pd_order_no, pd_order_amt, pd_pay_code, pd_cust_code)
VALUES
(1, '2018-01-06', 101, 113810, 2, 'AA001'),
(2, '2018-01-30', 102, 15000, 3, 'AA002'),
(3, '2018-02-20', 103, 43128, 4, 'AA003');
