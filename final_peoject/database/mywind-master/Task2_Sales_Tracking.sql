CREATE DATABASE northwind;
USE northwind;
SHOW TABLES;
SELECT * FROM orders;
SELECT COUNT(*) AS TotalOrders
FROM orders;
SELECT
    c.company,
    o.id AS OrderID,
    o.order_date
FROM customers c
JOIN orders o
ON c.id = o.customer_id;
SELECT
    p.product_name,
    od.quantity
FROM products p
JOIN order_details od
ON p.id = od.product_id;
SELECT
    order_id,
    SUM(quantity * unit_price) AS TotalAmount
FROM order_details
GROUP BY order_id;
SELECT
    c.company,
    COUNT(o.id) AS TotalOrders
FROM customers c
JOIN orders o
ON c.id = o.customer_id
GROUP BY c.company
ORDER BY TotalOrders DESC;
SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM order_details;
SELECT COUNT(*) FROM employees;
SELECT COUNT(*) AS OrdersCount
FROM orders;