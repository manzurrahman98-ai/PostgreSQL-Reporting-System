create or replace function get_customer_total_spending(cust_id int)
returns numeric as $$
declare
	total numeric;
begin
	select sum(total_amount)
	into total
	from orders
	where customer_id = cust_id;

	return total;
end;
$$ language plpgsql;


create or replace function get_total_sales()
returns numeric as $$
declare
	total_sales numeric;
begin
	select sum(total_amount)
	into total_sales
	from orders;

	return total_sales;
end;
$$ language plpgsql;