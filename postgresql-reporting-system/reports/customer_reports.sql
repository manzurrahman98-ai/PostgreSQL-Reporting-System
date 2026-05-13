-- Customers Joined Monthly
select
	date_trunc('month', join_date) as month,
	count(*) as new_customers
from customers
group by month;


-- Customers Without Orders
select
	c.full_name
from customers c
left join orders o
on c.customer_id = o.customer_id
where o.order_id is null;
