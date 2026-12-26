-- Order creation and management
-- Needs: schema/customer_orders.sql (creates the co_no_seq sequence and the
-- co_status, co_discount and co_final_amt columns), item_details, customer_details.

-- Discount rule used by create_order (by quantity):
--   below 50 = 0%, 50 to 149 = 5%, 150 to 200 = 10%, above 200 = 15%

CREATE OR REPLACE PROCEDURE create_order(
    p_customer_id VARCHAR, 
    p_item_id INT, 
    p_qty INT, 
    p_salesperson_id INT
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_price NUMERIC;
    v_item_name VARCHAR(100);
    v_cust_name VARCHAR(100);
    v_new_order_no INT; 
	v_discount_percent NUMERIC;
    v_cust_discount NUMERIC;
    v_gross_amt NUMERIC;
BEGIN
    -- 1. Fetch Item details
    SELECT id_item_price, id_item_name 
    INTO v_price, v_item_name
    FROM item_details 
    WHERE id_item_code = p_item_id; 

    -- 2. Fetch Customer name
    SELECT cust_name INTO v_cust_name
    FROM customer_details
    WHERE cust_code = p_customer_id;

    --  4. calculate gross amt
		v_gross_amt := v_price * p_qty;
  

    -- 4. Discount logic
	
	-- bands: below 50 = 0%, 50 to 149 = 5%, 150 to 200 = 10%, above 200 = 15%
	IF p_qty > 200 THEN 
		v_discount_percent := 15;
	ELSIF p_qty >= 150 THEN 
		v_discount_percent := 10;
	ELSIF p_qty >= 50 THEN 
		v_discount_percent := 5;
	ELSE 
		v_discount_percent := 0;	
	END IF;

	v_cust_discount := (v_price * p_qty) * (v_discount_percent / 100.0);	
 	v_new_order_no := nextval('co_no_seq'); 

    -- 5. Insert into customer_orders
    INSERT INTO customer_orders (
        co_no, co_oderdate, co_cust_code, co_qty, 
        co_item_price, co_amt, co_sd_userid, co_status , co_discount, co_final_amt
    )
    VALUES (
        v_new_order_no, CURRENT_DATE, p_customer_id, p_qty, 
        v_price, (v_price * p_qty), p_salesperson_id , 'Pending' , v_discount_percent , ROUND((v_gross_amt - v_cust_discount),2)
    );


    RAISE NOTICE 'Order % created for %. Discount: %', v_new_order_no, v_cust_name, ROUND(v_cust_discount,2);
END;
$$;

-- Example (creates one pending order, discount 0% for quantity 30):
-- CALL create_order('AA002', 10005, 30, 1001);

-- TODO (not finished): Order_Validation
-- Idea: call stock_status(item) before accepting an order.
--   IF stock is enough: insert the row into order_details and set the order status to 'Confirmed'.
--   ELSE: do not insert into order_details; add a restock request in po_details
--         and set the order status to 'Awaiting Purchase'.
