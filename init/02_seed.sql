INSERT INTO departments (name) VALUES
    ('Engineering'),
    ('Sales'),
    ('Marketing'),
    ('HR'),
    ('Finance');

INSERT INTO employees (name, department_id, manager_id, salary, hire_date) VALUES
    ('Alice Johnson', 1, NULL, 145000, '2018-03-01'),
    ('Bob Smith', 1, 1, 120000, '2019-05-14'),
    ('Carol White', 1, 1, 118000, '2020-01-20'),
    ('David Brown', 1, 2, 95000, '2021-07-11'),
    ('Eva Green', 1, 2, 98000, '2022-02-15'),
    ('Frank Wright', 2, NULL, 130000, '2017-09-01'),
    ('Grace Lee', 2, 6, 90000, '2019-11-03'),
    ('Henry Adams', 2, 6, 88000, '2020-06-18'),
    ('Isla Clark', 3, NULL, 110000, '2018-12-05'),
    ('Jack Turner', 3, 9, 82000, '2021-03-22'),
    ('Karen Hall', 4, NULL, 105000, '2019-04-09'),
    ('Liam Young', 4, 11, 75000, '2022-08-30'),
    ('Mia King', 5, NULL, 125000, '2017-01-17'),
    ('Noah Scott', 5, 13, 92000, '2020-10-04'),
    ('Olivia Baker', 5, 13, 89000, '2021-05-27');

INSERT INTO customers (name, email, country) VALUES
    ('John Miller', 'john.miller@example.com', 'USA'),
    ('Sofia Rossi', 'sofia.rossi@example.com', 'Italy'),
    ('Lukas Meyer', 'lukas.meyer@example.com', 'Germany'),
    ('Anna Kowalski', 'anna.kowalski@example.com', 'Poland'),
    ('Marco Silva', 'marco.silva@example.com', 'Brazil'),
    ('Emma Wilson', 'emma.wilson@example.com', 'UK'),
    ('Yuki Tanaka', 'yuki.tanaka@example.com', 'Japan'),
    ('Liu Wei', 'liu.wei@example.com', 'China'),
    ('Fatima Al-Sayed', 'fatima.alsayed@example.com', 'UAE'),
    ('Carlos Diaz', 'carlos.diaz@example.com', 'Mexico');

INSERT INTO products (name, category, price) VALUES
    ('Wireless Mouse', 'Electronics', 25.99),
    ('Mechanical Keyboard', 'Electronics', 79.99),
    ('USB-C Hub', 'Electronics', 34.50),
    ('Noise Cancelling Headphones', 'Electronics', 199.99),
    ('Standing Desk', 'Furniture', 349.00),
    ('Office Chair', 'Furniture', 219.00),
    ('Notebook Set', 'Stationery', 12.50),
    ('Fountain Pen', 'Stationery', 45.00),
    ('SQL Cookbook', 'Books', 39.99),
    ('Clean Code', 'Books', 32.50);

INSERT INTO orders (customer_id, order_date, status) VALUES
    (1, '2026-01-05', 'completed'),
    (2, '2026-01-08', 'completed'),
    (1, '2026-01-15', 'completed'),
    (3, '2026-01-20', 'pending'),
    (4, '2026-02-02', 'completed'),
    (5, '2026-02-05', 'cancelled'),
    (6, '2026-02-10', 'completed'),
    (2, '2026-02-14', 'completed'),
    (7, '2026-03-01', 'completed'),
    (8, '2026-03-05', 'pending'),
    (9, '2026-03-10', 'completed'),
    (10, '2026-03-12', 'completed'),
    (1, '2026-03-20', 'completed'),
    (3, '2026-04-01', 'completed'),
    (5, '2026-04-03', 'completed');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    (1, 1, 2, 25.99),
    (1, 2, 1, 79.99),
    (2, 4, 1, 199.99),
    (3, 3, 2, 34.50),
    (3, 7, 3, 12.50),
    (4, 5, 1, 349.00),
    (5, 6, 2, 219.00),
    (6, 8, 1, 45.00),
    (7, 9, 1, 39.99),
    (7, 10, 1, 32.50),
    (8, 1, 1, 25.99),
    (9, 2, 2, 79.99),
    (10, 4, 1, 199.99),
    (10, 3, 1, 34.50),
    (11, 7, 5, 12.50),
    (12, 5, 1, 349.00),
    (12, 6, 1, 219.00),
    (13, 9, 2, 39.99),
    (14, 10, 3, 32.50),
    (15, 8, 2, 45.00);
