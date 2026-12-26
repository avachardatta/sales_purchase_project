

CREATE TABLE item_details
( 
	id_item_code NUMERIC PRIMARY KEY, 
	id_item_name VARCHAR(20),
	id_item_price NUMERIC(10,2)
);


SELECT * FROM item_details;


INSERT INTO item_details
(
id_item_code , id_item_name, id_item_price
)
VALUES
('10001', 'Television', 1198),
('10002' ,'Home Theater', 500),
('10003','Cell Phone', 225),
('10004','Desk', 125),
('10005','Video Games', 58.5);



