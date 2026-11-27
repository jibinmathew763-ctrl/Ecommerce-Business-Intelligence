
USE ecommerce_business_analysis;

-- 1. Total Revenue
SELECT ROUND(SUM(p.payment_amount), 2) AS total_revenue
FROM Payments p
JOIN Orders o ON p.order_id = o.order_id
WHERE p.payment_status = 'Paid'
  AND o.order_status = 'Delivered';

-- 2. Monthly Revenue
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    ROUND(SUM(p.payment_amount), 2) AS monthly_revenue
FROM Orders o
JOIN Payments p ON o.order_id = p.order_id
WHERE o.order_status = 'Delivered'
  AND p.payment_status = 'Paid'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;

-- 3. Top 5 Best-Selling Products
SELECT
    p.product_name,
    SUM(oi.quantity) AS units_sold
FROM Order_Items oi
JOIN Products p ON oi.product_id = p.product_id
JOIN Orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC
LIMIT 5;

-- 4. Category-wise Revenue
SELECT
    p.category,
    ROUND(SUM(oi.quantity * p.price *
    (1 - oi.discount / 100)), 2) AS category_revenue
FROM Products p
JOIN Order_Items oi ON p.product_id = oi.product_id
JOIN Orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.category
ORDER BY category_revenue DESC;
