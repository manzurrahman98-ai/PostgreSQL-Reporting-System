create view sales_summary as
select
	date_trunc('month', order_date) as month,
	count(order_id) as total_orders,
	sum(total_amount) as total_sales
from orders
group by month;


create view customer_purchase_summary as 
select
	c.customer_id,
	c.full_name,
	count(o.order_id) as orders_count,
	sum(o.total_amount) as total_spent
from customers c
left join orders o
on c.customer_id = o.customer_id
group by c.customer_id, c.full_name;


create view incentory_status as
select
	product_name,
	stock_quantity,
	case
		when stock_quantity < 50 then 'Low Stock'
		else 'In Stock'
	end as inventory_status
from products;

