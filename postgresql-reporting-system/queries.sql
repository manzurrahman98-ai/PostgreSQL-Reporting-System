--Total Revenue
select sum(total_amount) as total_revenue
from orders;

--Monthly Sales Report
select
	date_trunc('month', order_date) as month,
	sum(total_amount) as monthly_sales
from orders
group by month
order by month;

-- Top Selling Products
select
	product_name,
	sum(oi.quantity) as total_sold
from order_items oi
join products p 
on oi.product_id = p.product_id
group by p.product_name
order by total_sold desc;

-- Best Customers
select
	c.full_name,
	sum(o.total_amount) as total_spent
from customers c
join orders o 
on c.customer_id = o.customer_id
group by c.full_name
order by total_spent desc;

-- Employee Sales Performance
select
	e.full_name,
	count(o.order_id) as total_orders,
	sum(o.total_amount) as sales_generated
from employees e
join orders o 
on e.employee_id = o.employee_id
group by e.full_name
order by sales_generated desc;

-- Low Stock Products
select
	product_name,
	stock_quantity
from products
where stock_quantity < 50;

-- Orders with Customer Details
select
	o.order_id,
	c.full_name,
	o.order_date,
	o.total_amount
from orders o
join customers c 
on o.customer_id = c.customer_id;

-- Product Category Revenue
select
	c.category_name,
	sum(oi.quantity * oi.price) as revenue
from order_items oi
join products p 
on oi.product_id = p.product_id
join categories c 
on p. category_id = c.category_id
group by c. category_name
order by revenue desc;
