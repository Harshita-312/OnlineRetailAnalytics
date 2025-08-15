-- 05_views.sql
USE OnlineRetailDB;

-- View: Total sales per customer
CREATE OR REPLACE VIEW CustomerSales AS
SELECT c.CustomerID, c.CustomerName, SUM(o.TotalAmount) AS TotalSpent
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.CustomerName;

-- View: Product sales summary
CREATE OR REPLACE VIEW ProductSales AS
SELECT p.ProductID, p.ProductName, SUM(od.Quantity) AS TotalQuantitySold, SUM(od.Quantity * od.UnitPrice) AS TotalRevenue
FROM Products p
JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY p.ProductID, p.ProductName;