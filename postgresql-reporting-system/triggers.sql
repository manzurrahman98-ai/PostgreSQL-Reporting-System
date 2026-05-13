create or replace function reduce_stock()
returns trigger as $$
begin
	update products
	set stock_quantity = stock_quantity = new.quantity
	where product_id = new.product_id;

	return new;
end;
$$ language plpgsql;

create trigger stock_update_trigger
after insert on order_items
for each row
execute function reduce_stock();