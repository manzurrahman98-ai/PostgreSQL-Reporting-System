INSERT INTO customers (full_name, email, city, country, join_date)
VALUES
('John Smith', 'john@gmail.com', 'New York', 'USA', '2024-01-10'),
('Sarah Johnson', 'sarah@gmail.com', 'Chicago', 'USA', '2024-02-15'),
('David Lee', 'david@gmail.com', 'London', 'UK', '2024-03-01'),
('Emma Brown', 'emma@gmail.com', 'Toronto', 'Canada', '2024-03-18'),
('Michael Clark', 'michael@gmail.com', 'Sydney', 'Australia', '2024-04-05');

INSERT INTO employees (full_name, department, salary, hire_date)
VALUES
('Alice Walker', 'Sales', 45000, '2022-01-10'),
('Robert King', 'Support', 40000, '2021-11-15'),
('Daniel Scott', 'Marketing', 50000, '2020-07-01'),
('Sophia Adams', 'Sales', 48000, '2023-02-10');

INSERT INTO categories (category_name)
VALUES
('Electronics'),
('Furniture'),
('Accessories');

INSERT INTO products (product_name, category_id, unit_price, stock_quantity)
VALUES
('Laptop', 1, 1200, 50),
('Smartphone', 1, 800, 100),
('Office Chair', 2, 150, 40),
('Desk', 2, 300, 25),
('Keyboard', 3, 60, 200),
('Mouse', 3, 35, 250);

INSERT INTO orders (customer_id, employee_id, order_date, total_amount)
VALUES
(1, 1, '2025-01-10', 1260),
(2, 1, '2025-01-15', 835),
(3, 2, '2025-02-01', 1500),
(4, 4, '2025-02-10', 360),
(5, 1, '2025-03-05', 1235);

INSERT INTO order_items (order_id, product_id, quantity, price)
VALUES
(1, 1, 1, 1200),
(1, 5, 1, 60),
(2, 2, 1, 800),
(2, 6, 1, 35),
(3, 1, 1, 1200),
(3, 3, 2, 150),
(4, 3, 2, 150),
(4, 6, 2, 30),
(5, 1, 1, 1200),
(5, 6, 1, 35);

INSERT INTO payments (order_id, payment_method, payment_date, amount)
VALUES
(1, 'Credit Card', '2025-01-10', 1260),
(2, 'PayPal', '2025-01-15', 835),
(3, 'Bank Transfer', '2025-02-01', 1500),
(4, 'Cash', '2025-02-10', 360),
(5, 'Credit Card', '2025-03-05', 1235);