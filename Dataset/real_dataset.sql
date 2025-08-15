CREATE DATABASE OnlineRetail_Real;
USE OnlineRetail_Real;


-- 1️⃣ Create Table
CREATE TABLE online_retail (
    Invoice VARCHAR(20),
    StockCode VARCHAR(20),
    `Description` VARCHAR(255),
    Quantity INT,
    InvoiceDate DATETIME,
    Price DECIMAL(10,2),
    `Customer ID` INT,
    Country VARCHAR(50)
);

-- 2️⃣ Load Merged CSV
LOAD DATA LOCAL INFILE 'C:/Users/user/OneDrive/Desktop/MySQL/Onlineretail_Analytics/Dataset/online_retail_merged.csv'
INTO TABLE online_retail
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- 3️⃣ Verify Data
SELECT * FROM online_retail LIMIT 10;

-- 4️⃣ Clean Data
DELETE FROM online_retail WHERE CustomerID IS NULL;
DELETE FROM online_retail WHERE Quantity <= 0;
DELETE FROM online_retail WHERE UnitPrice <= 0;

-- 5️⃣ Total Sales per Country
SELECT Country, SUM(Quantity * UnitPrice) AS TotalSales
FROM online_retail
GROUP BY Country
ORDER BY TotalSales DESC;

-- 6️⃣ Top 10 Products by Quantity Sold
SELECT Description, SUM(Quantity) AS TotalQuantity
FROM online_retail
GROUP BY Description
ORDER BY TotalQuantity DESC
LIMIT 10;

-- 7️⃣ Number of Unique Customers
SELECT COUNT(DISTINCT CustomerID) AS UniqueCustomers
FROM online_retail;

-- 8️⃣ Top 10 Customers by Revenue
SELECT CustomerID, SUM(Quantity * UnitPrice) AS TotalRevenue
FROM online_retail
GROUP BY CustomerID
ORDER BY TotalRevenue DESC
LIMIT 10;

-- 9️⃣ Most Profitable Products
SELECT Description, SUM(Quantity * UnitPrice) AS ProductRevenue
FROM online_retail
GROUP BY Description
ORDER BY ProductRevenue DESC
LIMIT 10;

-- 🔟 Monthly Sales Trend
SELECT DATE_FORMAT(InvoiceDate, '%Y-%m') AS Month, SUM(Quantity * UnitPrice) AS TotalSales
FROM online_retail
GROUP BY Month
ORDER BY Month;

-- 1️⃣1️⃣ Average Order Value per Country
SELECT Country, AVG(Quantity * UnitPrice) AS AvgOrderValue
FROM online_retail
GROUP BY Country
ORDER BY AvgOrderValue DESC;

-- 1️⃣2️⃣ Top 5 Countries by Number of Orders
SELECT Country, COUNT(DISTINCT InvoiceNo) AS NumberOfOrders
FROM online_retail
GROUP BY Country
ORDER BY NumberOfOrders DESC
LIMIT 5;