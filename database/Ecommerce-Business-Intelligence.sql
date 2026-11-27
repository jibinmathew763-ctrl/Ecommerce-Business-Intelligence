CREATE DATABASE ecommerce_business_analysis;
SHOW DATABASES;
USE ecommerce_business_analysis;
SELECT DATABASE();

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    city VARCHAR(50),
    state VARCHAR(50),
    age INT,
    registration_date DATE
);
DESCRIBE Customers;

CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL,
    cost DECIMAL(10,2) NOT NULL,
    stock_quantity INT DEFAULT 0
);
DESCRIBE Products;

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    order_status VARCHAR(30) DEFAULT 'Pending',

    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id)
);
DESCRIBE Orders;

CREATE TABLE Order_Items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    discount DECIMAL(5,2) DEFAULT 0,

    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id),

    FOREIGN KEY (product_id)
    REFERENCES Products(product_id)
);
DESCRIBE Order_Items;

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    payment_method VARCHAR(30),
    payment_amount DECIMAL(10,2) NOT NULL,
    payment_status VARCHAR(30) DEFAULT 'Pending',
    payment_date DATE,

    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id)
);
DESCRIBE Payments;

CREATE TABLE Returns (
    return_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    return_reason VARCHAR(255),
    return_date DATE,

    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id),

    FOREIGN KEY (product_id)
    REFERENCES Products(product_id)
);
DESCRIBE Returns;
SHOW TABLES;
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'ecommerce_business_analysis'
AND REFERENCED_TABLE_NAME IS NOT NULL;


INSERT INTO Customers
(first_name, last_name, email, city, state, age, registration_date)
VALUES
('Arjun', 'Kumar', 'arjun@gmail.com', 'Alappuzha', 'Kerala', 24, '2025-01-10'),
('Rahul', 'Sharma', 'rahul@gmail.com', 'Mumbai', 'Maharashtra', 28, '2025-01-15'),
('Priya', 'Nair', 'priya@gmail.com', 'Kochi', 'Kerala', 25, '2025-02-05'),
('Amit', 'Verma', 'amit@gmail.com', 'Delhi', 'Delhi', 32, '2025-02-12'),
('Sneha', 'Reddy', 'sneha@gmail.com', 'Hyderabad', 'Telangana', 26, '2025-02-20'),
('Vijay', 'Patel', 'vijay@gmail.com', 'Ahmedabad', 'Gujarat', 30, '2025-03-01'),
('Anjali', 'Menon', 'anjali@gmail.com', 'Thrissur', 'Kerala', 23, '2025-03-08'),
('Karthik', 'Iyer', 'karthik@gmail.com', 'Chennai', 'Tamil Nadu', 29, '2025-03-15'),
('Neha', 'Singh', 'neha@gmail.com', 'Bangalore', 'Karnataka', 27, '2025-04-02'),
('Suresh', 'Das', 'suresh@gmail.com', 'Kozhikode', 'Kerala', 35, '2025-04-10'),
('Divya', 'Krishnan', 'divya@gmail.com', 'Coimbatore', 'Tamil Nadu', 24, '2025-04-18'),
('Rohit', 'Mehta', 'rohit@gmail.com', 'Pune', 'Maharashtra', 31, '2025-05-05'),
('Meera', 'Pillai', 'meera@gmail.com', 'Kottayam', 'Kerala', 26, '2025-05-12'),
('Akash', 'Gupta', 'akash@gmail.com', 'Jaipur', 'Rajasthan', 28, '2025-05-20'),
('Lakshmi', 'Rao', 'lakshmi@gmail.com', 'Mysore', 'Karnataka', 33, '2025-06-01'),
('Nikhil', 'Thomas', 'nikhil@gmail.com', 'Kannur', 'Kerala', 25, '2025-06-10'),
('Pooja', 'Shah', 'pooja@gmail.com', 'Surat', 'Gujarat', 29, '2025-06-18'),
('Manoj', 'Kumar', 'manoj@gmail.com', 'Trivandrum', 'Kerala', 34, '2025-07-02'),
('Asha', 'Devi', 'asha@gmail.com', 'Visakhapatnam', 'Andhra Pradesh', 27, '2025-07-15'),
('Varun', 'Joshi', 'varun@gmail.com', 'Bhopal', 'Madhya Pradesh', 30, '2025-07-25');

SELECT * FROM Customers;
SELECT COUNT(*) AS total_customers
FROM Customers;

INSERT INTO Products
(product_name, category, price, cost, stock_quantity)
VALUES
('HP Laptop', 'Electronics', 55000.00, 45000.00, 15),
('Samsung Smartphone', 'Electronics', 25000.00, 19000.00, 25),
('Wireless Mouse', 'Electronics', 799.00, 400.00, 50),
('Bluetooth Headphones', 'Electronics', 1999.00, 1100.00, 30),
('Cotton T-Shirt', 'Fashion', 599.00, 250.00, 100),
('Mens Jeans', 'Fashion', 1499.00, 800.00, 45),
('Womens Kurti', 'Fashion', 999.00, 500.00, 60),
('Running Shoes', 'Fashion', 2499.00, 1500.00, 35),
('Mixer Grinder', 'Home & Kitchen', 3499.00, 2500.00, 20),
('Electric Kettle', 'Home & Kitchen', 1299.00, 750.00, 40),
('Water Bottle', 'Home & Kitchen', 399.00, 150.00, 80),
('Face Wash', 'Beauty', 249.00, 120.00, 70),
('Skin Care Kit', 'Beauty', 1499.00, 850.00, 25),
('Cricket Bat', 'Sports', 1999.00, 1200.00, 18),
('Yoga Mat', 'Sports', 799.00, 350.00, 5);

SELECT * FROM Products;
SELECT COUNT(*) AS total_products
FROM Products;


INSERT INTO Orders
(customer_id, order_date, order_status)
VALUES
(1, '2025-01-12', 'Delivered'),
(2, '2025-01-18', 'Delivered'),
(3, '2025-02-07', 'Delivered'),
(4, '2025-02-15', 'Cancelled'),
(5, '2025-02-22', 'Delivered'),
(6, '2025-03-05', 'Shipped'),
(7, '2025-03-12', 'Delivered'),
(8, '2025-03-20', 'Processing'),
(9, '2025-04-05', 'Delivered'),
(10, '2025-04-14', 'Delivered'),
(1, '2025-04-20', 'Delivered'),
(11, '2025-04-25', 'Cancelled'),
(12, '2025-05-08', 'Delivered'),
(13, '2025-05-15', 'Shipped'),
(14, '2025-05-22', 'Delivered'),
(15, '2025-06-05', 'Processing'),
(16, '2025-06-12', 'Delivered'),
(17, '2025-06-20', 'Delivered'),
(18, '2025-07-05', 'Cancelled'),
(19, '2025-07-18', 'Delivered'),
(20, '2025-07-28', 'Shipped'),
(2, '2025-08-05', 'Delivered'),
(3, '2025-08-12', 'Delivered'),
(5, '2025-08-20', 'Processing'),
(7, '2025-09-02', 'Delivered'),
(9, '2025-09-15', 'Delivered'),
(11, '2025-10-05', 'Cancelled'),
(13, '2025-10-18', 'Delivered'),
(15, '2025-11-02', 'Shipped'),
(1, '2025-11-15', 'Delivered');

SELECT * FROM Orders;

SELECT COUNT(*) AS total_orders
FROM Orders;


INSERT INTO Order_Items
(order_id, product_id, quantity, discount)
VALUES
(1, 1, 1, 5.00),
(1, 3, 2, 0.00),
(2, 2, 1, 10.00),
(2, 4, 1, 5.00),
(3, 5, 3, 0.00),
(3, 6, 1, 5.00),
(4, 7, 2, 0.00),
(5, 8, 1, 10.00),
(5, 11, 2, 0.00),
(6, 9, 1, 5.00),
(7, 10, 2, 0.00),
(7, 12, 3, 0.00),
(8, 13, 1, 10.00),
(9, 14, 1, 5.00),
(9, 15, 2, 0.00),
(10, 1, 1, 8.00),
(11, 2, 2, 5.00),
(12, 3, 3, 0.00),
(13, 4, 2, 10.00),
(14, 5, 2, 0.00),
(15, 6, 1, 5.00),
(16, 7, 3, 10.00),
(17, 8, 1, 0.00),
(18, 9, 1, 5.00),
(19, 10, 2, 0.00),
(20, 11, 4, 10.00),
(21, 12, 2, 0.00),
(22, 13, 1, 5.00),
(23, 14, 2, 0.00),
(24, 15, 3, 10.00),
(25, 1, 1, 5.00),
(26, 2, 1, 0.00),
(27, 3, 2, 5.00),
(28, 4, 1, 0.00),
(29, 5, 4, 10.00),
(30, 6, 2, 0.00),
(30, 7, 1, 5.00),
(28, 8, 1, 0.00),
(26, 9, 2, 10.00),
(24, 10, 1, 0.00),
(22, 11, 3, 5.00),
(20, 12, 2, 0.00),
(18, 13, 1, 10.00),
(16, 14, 1, 0.00),
(14, 15, 2, 5.00);

SELECT COUNT(*) AS total_order_items
FROM Order_Items;


INSERT INTO Payments
(order_id, payment_method, payment_amount, payment_status, payment_date)
VALUES
(1, 'UPI', 56618.05, 'Paid', '2025-01-12'),
(2, 'Credit Card', 26248.10, 'Paid', '2025-01-18'),
(3, 'Debit Card', 3894.15, 'Paid', '2025-02-07'),
(4, 'UPI', 0.00, 'Failed', '2025-02-15'),
(5, 'Cash on Delivery', 2848.10, 'Paid', '2025-02-22'),
(6, 'UPI', 3324.05, 'Pending', '2025-03-05'),
(7, 'Credit Card', 3346.00, 'Paid', '2025-03-12'),
(8, 'Debit Card', 1349.10, 'Pending', '2025-03-20'),
(9, 'UPI', 3598.05, 'Paid', '2025-04-05'),
(10, 'Net Banking', 50600.00, 'Paid', '2025-04-14'),
(11, 'UPI', 47500.00, 'Paid', '2025-04-20'),
(12, 'Credit Card', 0.00, 'Failed', '2025-04-25'),
(13, 'Debit Card', 2158.20, 'Paid', '2025-05-08'),
(14, 'UPI', 1499.00, 'Paid', '2025-05-15'),
(15, 'Cash on Delivery', 1424.05, 'Paid', '2025-05-22'),
(16, 'UPI', 2945.70, 'Paid', '2025-06-05'),
(17, 'Credit Card', 2499.00, 'Paid', '2025-06-12'),
(18, 'Debit Card', 3324.05, 'Failed', '2025-06-20'),
(19, 'UPI', 2598.00, 'Paid', '2025-07-05'),
(20, 'Net Banking', 1596.00, 'Paid', '2025-07-18'),
(21, 'UPI', 747.00, 'Paid', '2025-07-28'),
(22, 'Credit Card', 2399.10, 'Paid', '2025-08-05'),
(23, 'Debit Card', 4398.00, 'Paid', '2025-08-12'),
(24, 'UPI', 1349.10, 'Pending', '2025-08-20'),
(25, 'Cash on Delivery', 55100.00, 'Paid', '2025-09-02'),
(26, 'UPI', 2249.10, 'Paid', '2025-09-15'),
(27, 'Credit Card', 0.00, 'Failed', '2025-10-05'),
(28, 'Debit Card', 2099.00, 'Paid', '2025-10-18'),
(29, 'UPI', 2156.40, 'Paid', '2025-11-02'),
(30, 'Net Banking', 1999.00, 'Paid', '2025-11-15');

SELECT COUNT(*) AS total_payments
FROM Payments;

INSERT INTO Returns
(order_id, product_id, return_reason, return_date)
VALUES
(5, 8, 'Size issue', '2025-02-25'),
(9, 14, 'Damaged product', '2025-04-10'),
(14, 15, 'Product not as expected', '2025-05-25'),
(20, 11, 'Defective product', '2025-08-02'),
(29, 5, 'Wrong item received', '2025-11-05');

SELECT COUNT(*) AS total_returns
FROM Returns;

SELECT 'Customers' AS table_name, COUNT(*) AS total_records
FROM Customers

UNION ALL

SELECT 'Products', COUNT(*)
FROM Products

UNION ALL

SELECT 'Orders', COUNT(*)
FROM Orders

UNION ALL

SELECT 'Order_Items', COUNT(*)
FROM Order_Items

UNION ALL

SELECT 'Payments', COUNT(*)
FROM Payments

UNION ALL

SELECT 'Returns', COUNT(*)
FROM Returns;
SELECT *
FROM Customers
WHERE first_name IS NULL
   OR last_name IS NULL
   OR email IS NULL;
   
   SELECT email, COUNT(*) AS duplicate_count
FROM Customers
GROUP BY email
HAVING COUNT(*) > 1;

SELECT *
FROM Products
WHERE price <= 0
   OR cost <= 0;
   
   SELECT *
FROM Products
WHERE stock_quantity < 0;

SELECT *
FROM Orders
WHERE order_status NOT IN (
    'Delivered',
    'Shipped',
    'Processing',
    'Cancelled'
);
SELECT *
FROM Payments
WHERE payment_status NOT IN (
    'Paid',
    'Pending',
    'Failed'
);

SELECT *
FROM Payments
WHERE payment_amount < 0
   OR payment_amount IS NULL;
   
   SELECT *
FROM Returns
WHERE return_reason IS NULL
   OR return_date IS NULL;
   
   SELECT
    r.return_id,
    r.order_id,
    r.product_id
FROM Returns r
LEFT JOIN Order_Items oi
    ON r.order_id = oi.order_id
    AND r.product_id = oi.product_id
WHERE oi.order_item_id IS NULL;

SELECT
    p.order_id,
    p.payment_amount,
    ROUND(SUM(
        oi.quantity * pr.price *
        (1 - oi.discount / 100)
    ), 2) AS actual_order_total
FROM Payments p
JOIN Order_Items oi
    ON p.order_id = oi.order_id
JOIN Products pr
    ON oi.product_id = pr.product_id
WHERE p.payment_status = 'Paid'
GROUP BY p.order_id, p.payment_amount
HAVING ABS(
    p.payment_amount -
    SUM(oi.quantity * pr.price * (1 - oi.discount / 100))
) > 0.01;

SELECT
    p.order_id,
    p.payment_amount AS old_amount,
    ROUND(SUM(
        oi.quantity * pr.price *
        (1 - oi.discount / 100)
    ), 2) AS correct_amount,
    p.payment_status
FROM Payments p
JOIN Order_Items oi
    ON p.order_id = oi.order_id
JOIN Products pr
    ON oi.product_id = pr.product_id
WHERE p.payment_status = 'Paid'
GROUP BY
    p.order_id,
    p.payment_amount,
    p.payment_status
HAVING ABS(
    p.payment_amount -
    SUM(oi.quantity * pr.price * (1 - oi.discount / 100))
) > 0.01;
SET SQL_SAFE_UPDATES = 0;
 UPDATE Payments p
JOIN (
    SELECT
        oi.order_id,
        ROUND(SUM(
            oi.quantity * pr.price *
            (1 - oi.discount / 100)
        ), 2) AS correct_amount
    FROM Order_Items oi
    JOIN Products pr
        ON oi.product_id = pr.product_id
    GROUP BY oi.order_id
) totals
ON p.order_id = totals.order_id
SET p.payment_amount = totals.correct_amount
WHERE p.payment_status = 'Paid';

SELECT
    ROUND(SUM(p.payment_amount), 2) AS total_revenue
FROM Payments p
JOIN Orders o
    ON p.order_id = o.order_id
WHERE p.payment_status = 'Paid'
AND o.order_status = 'Delivered';

SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    ROUND(SUM(p.payment_amount), 2) AS monthly_revenue
FROM Orders o
JOIN Payments p
    ON o.order_id = p.order_id
WHERE p.payment_status = 'Paid'
AND o.order_status = 'Delivered'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;

SELECT
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold,
    ROUND(SUM(
        oi.quantity * p.price *
        (1 - oi.discount / 100)
    ), 2) AS total_sales
FROM Order_Items oi
JOIN Products p
    ON oi.product_id = p.product_id
JOIN Orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_sold DESC
LIMIT 5;

SELECT
    p.category,
    SUM(oi.quantity) AS total_quantity_sold,
    ROUND(
        SUM(
            oi.quantity * p.price *
            (1 - oi.discount / 100)
        ), 2
    ) AS total_revenue
FROM Products p
JOIN Order_Items oi
    ON p.product_id = oi.product_id
JOIN Orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.category
ORDER BY total_revenue DESC;

SELECT category, COUNT(*)
FROM Products
GROUP BY category;
SELECT category, COUNT(*) AS total_products
FROM Products
GROUP BY category;
SELECT
    category,
    COUNT(*) AS total_products
FROM Products
GROUP BY category;
SELECT
    product_name,
    price
FROM Products
ORDER BY price DESC;

SELECT
    product_name,
    price
FROM Products
ORDER BY price DESC
LIMIT 5;

SELECT
    product_name,
    category,
    price
FROM Products
WHERE category = 'Electronics'
AND price > 1000;

SELECT
    product_name,
    category,
    price
FROM Products
WHERE category = 'Electronics'
OR category = 'Fashion';
SELECT
    product_name,
    price
FROM Products
WHERE price BETWEEN 500 AND 2000;
SELECT
    product_name,
    category,
    price
FROM Products
WHERE category IN (
    'Electronics',
    'Fashion',
    'Sports'
);

USE ecommerce_business_analysis;
SELECT DATABASE();
SELECT
    product_name,
    category,
    price
FROM Products
WHERE category IN (
    'Electronics',
    'Fashion',
    'Sports'
);

SELECT *
FROM Products
WHERE category IN ('Electronics', 'Fashion', 'Sports');

SELECT *
FROM Products
WHERE product_name LIKE '%Phone%';

SELECT *
FROM Customers
WHERE city IS NULL;

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(o.order_id) AS total_orders
FROM Customers c
JOIN Orders o
    ON c.customer_id = o.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY total_orders DESC
LIMIT 5;

SELECT
    c.state,
    ROUND(SUM(p.payment_amount), 2) AS total_revenue
FROM Customers c
JOIN Orders o
    ON c.customer_id = o.customer_id
JOIN Payments p
    ON o.order_id = p.order_id
WHERE o.order_status = 'Delivered'
AND p.payment_status = 'Paid'
GROUP BY c.state
ORDER BY total_revenue DESC;
SELECT
    ROUND(AVG(payment_amount), 2) AS average_order_value
FROM Payments p
JOIN Orders o
    ON p.order_id = o.order_id
WHERE p.payment_status = 'Paid'
AND o.order_status = 'Delivered';

SELECT
    c.customer_id,
    c.first_name,
    COUNT(o.order_id) AS total_orders
FROM Customers c
JOIN Orders o
    ON c.customer_id = o.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.first_name
HAVING COUNT(o.order_id) > 1;

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM Orders
GROUP BY order_status
ORDER BY total_orders DESC;

SELECT
    product_name,
    category,
    stock_quantity
FROM Products
WHERE stock_quantity <= 20
ORDER BY stock_quantity ASC;
SELECT
    product_name,
    price,
    cost,
    (price - cost) AS profit_per_unit
FROM Products
ORDER BY profit_per_unit DESC;

SELECT
    ROUND(
        SUM(
            oi.quantity *
            (p.price - p.cost) *
            (1 - oi.discount / 100)
        ), 2
    ) AS total_gross_profit
FROM Order_Items oi
JOIN Products p
    ON oi.product_id = p.product_id
JOIN Orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered';

SELECT
    COUNT(*) AS cancelled_orders
FROM Orders
WHERE order_status = 'Cancelled';

SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    ROUND(SUM(payment_amount), 2) AS total_amount
FROM Payments
WHERE payment_status = 'Paid'
GROUP BY payment_method
ORDER BY total_transactions DESC;

SELECT
    p.category,
    ROUND(
        SUM(oi.quantity * p.price * (1 - oi.discount / 100)),
        2
    ) AS category_revenue
FROM Products p
JOIN Order_Items oi
    ON p.product_id = oi.product_id
JOIN Orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.category
ORDER BY category_revenue DESC;

SELECT
    c.customer_id,
    c.first_name,
    c.last_name
FROM Customers c
LEFT JOIN Orders o
    ON c.customer_id = o.customer_id
    AND o.order_status = 'Delivered'
WHERE o.order_id IS NULL;
SELECT
    return_reason,
    COUNT(*) AS total_returns
FROM Returns
GROUP BY return_reason
ORDER BY total_returns DESC;
CREATE OR REPLACE VIEW vw_sales_details AS
SELECT
    o.order_id,
    o.order_date,
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.state,
    p.product_name,
    p.category,
    oi.quantity,
    p.price,
    oi.discount,
    ROUND(
        oi.quantity * p.price * (1 - oi.discount / 100),
        2
    ) AS line_total
FROM Orders o
JOIN Customers c
    ON o.customer_id = c.customer_id
JOIN Order_Items oi
    ON o.order_id = oi.order_id
JOIN Products p
    ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered';
SELECT *
FROM vw_sales_details
LIMIT 10;
CREATE OR REPLACE VIEW vw_monthly_revenue AS
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    ROUND(SUM(p.payment_amount), 2) AS monthly_revenue
FROM Orders o
JOIN Payments p
    ON o.order_id = p.order_id
WHERE o.order_status = 'Delivered'
    AND p.payment_status = 'Paid'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m');
SELECT *
FROM vw_monthly_revenue
ORDER BY sales_month;
SHOW FULL TABLES;
SELECT 'Customers' AS table_name, COUNT(*) AS total FROM Customers
UNION ALL
SELECT 'Products', COUNT(*) FROM Products
UNION ALL
SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL
SELECT 'Order_Items', COUNT(*) FROM Order_Items
UNION ALL
SELECT 'Payments', COUNT(*) FROM Payments
UNION ALL
SELECT 'Returns', COUNT(*) FROM Returns;