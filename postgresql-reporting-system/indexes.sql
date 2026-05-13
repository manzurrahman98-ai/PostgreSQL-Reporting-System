create index idx_orders_customer
on orders(customer_id);

create index idx_orders_date
on orders(order_date);

create index idx_products_category
on products(category_id);

create index idx_order_items_products
on order_items(product_id);