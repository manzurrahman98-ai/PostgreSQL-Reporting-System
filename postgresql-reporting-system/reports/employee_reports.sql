-- Employee Performance
select
	e.full_name,
	count(o.order_id) as handled_orders,
	sum(o.total_amount) as revenue_generated
from employees e
left join orders o
on e.employee_id = o.employee_id
group by e.full_name
order by revenue_generated desc;