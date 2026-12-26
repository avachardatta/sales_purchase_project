-- Stored procedures
-- create_order and update_customer_payment live in order_management.sql and payment_management.sql.
-- stock_status() lives in inventory_management.sql.
-- This file holds the Central-region order procedure, which also writes the order_details row.
-- Needs: the schema/ tables and the co_no_seq sequence (created in schema/customer_orders.sql).

CREATE OR REPLACE PROCEDURE create_order_for_central_region(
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
    v_region VARCHAR(50) := 'Central'; -- this procedure always books the order to the Central region
    v_new_order_no INT;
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

    v_new_order_no := nextval('co_no_seq');

    -- 5. Insert into customer_orders
    INSERT INTO customer_orders (
        co_no, co_oderdate, co_cust_code, co_qty, 
        co_item_price, co_amt, co_sd_userid, co_final_amt
    )
    VALUES (
        v_new_order_no, CURRENT_DATE, p_customer_id, p_qty, 
        v_price, (v_price * p_qty), p_salesperson_id, (v_price * p_qty)
    );

    -- 6. Insert into order_details
    INSERT INTO order_details (
        od_no, od_date, od_region, od_sd_userid, 
        od_item, od_cust_code, od_units, od_unit_price, 
        od_sale_amt, od_item_code
    )
    VALUES (
        v_new_order_no, CURRENT_DATE, v_region, p_salesperson_id, 
        v_item_name, p_customer_id, p_qty, v_price, 
        (v_price * p_qty), p_item_id
    );

    RAISE NOTICE 'Order % created successfully for %', v_new_order_no, v_cust_name;
END;
$$;

-- Example:
-- CALL create_order_for_central_region('AA002', 10002, 100, 1001);

-- Ideas not built yet:
--   * lower stock in inventory_stocks when an order is placed
--   * re-order alert when stock falls to a minimum level
