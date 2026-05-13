-- Daily Sales
select 
	order_date,
	sum(total_amount) as daily_sales
from orders
group by order_date
order by order_date;


-- Highest Revenue Day
select
	order_date,
	sum(total_amount) as revenue
from orders
group by order_date
order by revenue desc
limit 1;