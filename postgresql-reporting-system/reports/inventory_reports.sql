-- Inventory Value
select
	product_name,
	stock_quantity,
	unit_price,
	stock_quantity * unit_price as inventory_value
from products;


-- Total Inventory Worth
select
	sum(stock_quantity * unit_price) as total_inventory_value
from products;
	