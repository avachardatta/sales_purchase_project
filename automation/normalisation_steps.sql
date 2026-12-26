-- Primary keys are created inside the CREATE TABLE statements in schema/.
-- This file links the tables with foreign keys, so an order can't point to a
-- customer, item or salesperson that doesn't exist.

-- Link Orders to Customers
ALTER TABLE customer_orders 
ADD CONSTRAINT fk_co_customer 
FOREIGN KEY (co_cust_code) REFERENCES customer_details(cust_code);

-- Link Orders to Salesmen
ALTER TABLE customer_orders 
ADD CONSTRAINT fk_co_salesman 
FOREIGN KEY (co_sd_userid) REFERENCES salesman_details(sd_userid);

-- Link Purchase Orders to Items
ALTER TABLE po_details 
ADD CONSTRAINT fk_po_item 
FOREIGN KEY (po_po_item_code) REFERENCES item_details(id_item_code);

-- Link Purchase Orders to Suppliers
ALTER TABLE po_details 
ADD CONSTRAINT fk_po_supplier 
FOREIGN KEY (po_sup_code) REFERENCES supplier_details(sp_code);
