USE OnlineRetailDB;

-- Total sales by country
SELECT c.Country, SUM(o.TotalAmount) AS TotalSales
From Orders o 
JOIN Customers c ON o.CustomerID = c. CustomerID
GROUP BY c.Country
ORDER BY TotalSales DESC;


-- Top 5 Products by quantity sold 
SELECT p.ProductName, SUM(od.Quantity) AS TotalQuantity
FROM OrderDetails od
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY TotalQuantity DESC
LIMIT 5;


-- Monthly Revenue
SELECT DATA_FORMAT(o.OrderDate, '%Y-%m') AS Month, SUM(o.TotalAmount) AS Revenue
FROM Orders o
GROUP BY Month
ORDER BY Month;


-- Top 5 Customers by spending 
SELECT c.CustomerName, SUM(o.TotalAmount) AS TotalSpent
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
GROUP BY c.CustomerName
ORDER BY TotalSpent DESC
LIMIT 5;