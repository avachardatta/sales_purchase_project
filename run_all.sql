-- Builds the whole database in the right order.
-- Usage (from the repo folder, on an empty database):
--   psql -d your_database -v ON_ERROR_STOP=1 -f run_all.sql

\i schema/item_details.sql
\i schema/godown_details.sql
\i schema/supplier_details.sql
\i schema/salesman_details.sql
\i schema/customer_details.sql
\i schema/customer_orders.sql
\i schema/order_details.sql
\i schema/payment_type.sql
\i schema/payment_details.sql
\i schema/po_details.sql
\i schema/inventory_stocks.sql

\i automation/normalisation_steps.sql
\i automation/inventory_management.sql
\i automation/order_management.sql
\i automation/payment_management.sql
\i automation/stored_procedures.sql

\i reporting/aggregate_functions.sql
\i reporting/analytics_functions.sql
\i reporting/business_scenarios.sql
\i reporting/group_by_and_having.sql
\i reporting/joins.sql
\i reporting/queries_by_business_cycle.sql
\i reporting/subqueries.sql
\i reporting/window_functions.sql
