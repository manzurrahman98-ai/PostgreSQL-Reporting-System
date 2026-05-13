-- This removes the tables and any linked constraints
DROP TABLE IF EXISTS payments CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

-- Now you can run your CREATE TABLE and INSERT scripts again.

create table customers (
customer_id serial primary key,
full_name varchar(100) not null,
email varchar(100) unique not null,
city varchar(50),
country varchar(50),
join_date date default current_date
);

create table employees (
employee_id serial primary key,
full_name varchar(100) not null,
department varchar(50),
salary numeric(10,2),
hire_date date
);

create table categories (
category_id serial primary key,
category_name varchar(50) unique
);

create table products (
product_id serial primary key,
product_name varchar(100) not null,
category_id int references categories(category_id),
unit_price numeric(10,2),
stock_quantity int
);

create table orders (
order_id serial primary key,
customer_id int references customers(customer_id),
employee_id int references employees(employee_id),
order_date date default current_date,
total_amount numeric(10,2)
);

create table order_items (
order_item_id serial primary key,
order_id int references orders(order_id),
product_id int references products(product_id),
quantity int,
price numeric(10,2)
);

create table payments (
payment_id serial primary key,
order_id int references orders(order_id),
payment_method varchar(50),
payment_date date,
amount numeric(10,2)
);

