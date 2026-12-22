
SELECT * FROM Customers;

SELECT * FROM Products WHERE price > 5000;

SELECT * FROM Products ORDER BY price DESC;

SELECT category, COUNT(*) AS Total_Products
FROM Products GROUP BY category;

SELECT SUM(od.quantity * p.price) AS Total_Revenue
FROM Order_Details od
JOIN Products p ON od.product_id = p.product_id;

SELECT c.customer_name,
SUM(od.quantity * p.price) AS Total_Sales
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Details od ON o.order_id = od.order_id
JOIN Products p ON od.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name;

SELECT p.product_name,
SUM(od.quantity * p.price) AS Total_Revenue
FROM Products p
JOIN Order_Details od ON p.product_id = od.product_id
GROUP BY p.product_id, p.product_name;
