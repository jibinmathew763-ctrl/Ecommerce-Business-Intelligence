USE ecommerce_business_analysis;

-- View 1: Sales Details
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
JOIN Customers c ON o.customer_id = c.customer_id
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered';

-- View 2: Monthly Revenue
CREATE OR REPLACE VIEW vw_monthly_revenue AS
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    ROUND(SUM(p.payment_amount), 2) AS monthly_revenue
FROM Orders o
JOIN Payments p ON o.order_id = p.order_id
WHERE o.order_status = 'Delivered'
  AND p.payment_status = 'Paid'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m');