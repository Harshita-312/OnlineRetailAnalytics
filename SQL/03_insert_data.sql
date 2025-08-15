-- 03_insert_data.sql
USE OnlineRetailDB;

-- Customers
INSERT INTO Customers (CustomerName, Email, PhoneNumber, Country, City, PostalCode, JoinDate) 
VALUES
('Alice Smith','alice@example.com','1234567890','USA','New York','10001','2023-01-10'),
('Bob Johnson','bob@example.com','2345678901','UK','London','SW1A1AA','2023-02-15'),
('Carol Lee','carol@example.com','3456789012','Canada','Toronto','M5H2N2','2023-03-20'),
('David Brown','david@example.com','4567890123','USA','Chicago','60601','2023-04-05'),
('Eva Green','eva@example.com','5678901234','Australia','Sydney','2000','2023-05-12'),
('Frank White','frank@example.com','6789012345','Germany','Berlin','10115','2023-06-18'),
('Grace Black','grace@example.com','7890123456','France','Paris','75001','2023-07-25'),
('Henry Young','henry@example.com','8901234567','India','Mumbai','400001','2023-08-02'),
('Isla Scott','isla@example.com','9012345678','UK','Manchester','M1 1AE','2023-09-14'),
('Jack King','jack@example.com','0123456789','USA','Los Angeles','90001','2023-10-20');

-- Products
INSERT INTO Products (ProductName, Category, Price, StockQuantity, Supplier)
VALUES
('Laptop','Electronics',1200.00,50,'TechSupply'),
('Headphones','Electronics',150.00,200,'AudioWorld'),
('Smartphone','Electronics',800.00,100,'PhoneMart'),
('Desk Chair','Furniture',250.00,75,'HomeComfort'),
('Coffee Table','Furniture',180.00,60,'HomeComfort'),
('Notebook','Stationery',5.00,500,'OfficeSupplies'),
('Pen','Stationery',2.00,1000,'OfficeSupplies'),
('Monitor','Electronics',300.00,80,'TechSupply'),
('Backpack','Accessories',50.00,150,'BagStore'),
('Shoes','Apparel',120.00,120,'FashionHub');

-- Orders
INSERT INTO Orders (CustomerID, OrderDate, TotalAmount, PaymentMethod, Status) 
VALUES
(1,'2023-01-15',1350.00,'Credit Card','Delivered'),
(2,'2023-02-20',800.00,'PayPal','Shipped'),
(3,'2023-03-25',1205.00,'Debit Card','Delivered'),
(4,'2023-04-10',450.00,'Credit Card','Pending'),
(5,'2023-05-18',180.00,'PayPal','Delivered'),
(6,'2023-06-20',250.00,'Credit Card','Cancelled'),
(7,'2023-07-30',75.00,'Debit Card','Delivered'),
(8,'2023-08-05',320.00,'PayPal','Shipped'),
(9,'2023-09-20',120.00,'Credit Card','Delivered'),
(10,'2023-10-25',1500.00,'Debit Card','Pending');

-- OrderDetails
INSERT INTO OrderDetails (OrderID, ProductID, Quantity, UnitPrice, Discount) 
VALUES
(1,1,1,1200.00,0.00),
(1,2,1,150.00,0.00),
(2,3,1,800.00,0.00),
(3,1,1,1200.00,0.00),
(3,6,1,5.00,0.00),
(4,4,2,250.00,0.00),
(5,5,1,180.00,0.00),
(6,4,1,250.00,0.00),
(7,7,3,2.00,0.00),
(8,8,1,300.00,0.00),
(9,9,2,50.00,0.00),
(10,1,1,1200.00,0.00),
(10,10,1,120.00,0.00);