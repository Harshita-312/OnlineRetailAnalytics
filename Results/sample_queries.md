PS C:\Users\user\OneDrive\Desktop\MySQL\Onlineretail_Analytics> cd SQL
PS C:\Users\user\OneDrive\Desktop\MySQL\Onlineretail_Analytics\SQL> mysql -u root -p
Enter password: *******
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 9
Server version: 8.0.43 MySQL Community Server - GPL      

Copyright (c) 2000, 2025, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> source "C:/Users/user/OneDrive/Desktop/MySQL/Onoineretail Analytics/SQL/01_create_database.sql";
ERROR:
Failed to open file '"C:\Users\user\OneDrive\Desktop\MySQL\Onoineretail Analytics\SQL\01_create_database.sql"', error: 22
mysql> source "C:/Users/user/OneDrive/Desktop/MySQL/Onoineretail Analytics/SQL/02_create_tables.sql";
ERROR:
Failed to open file '"C:\Users\user\OneDrive\Desktop\MySQL\Onoineretail Analytics\SQL\02_create_tables.sql"', error: 22
mysql> source "C:/Users/user/OneDrive/Desktop/MySQL/Onoineretail Analytics/SQL/03_insert_data.sql";
ERROR:
Failed to open file '"C:\Users\user\OneDrive\Desktop\MySQL\Onoineretail Analytics\SQL\03_insert_data.sql"', error: 22
mysql> source "C:/Users/user/OneDrive/Desktop/MySQL/Onoineretail Analytics/SQL/04_analytics_queries.sql";
ERROR:
Failed to open file '"C:\Users\user\OneDrive\Desktop\MySQL\Onoineretail Analytics\SQL\04_analytics_queries.sql"', error: 22
mysql> source "C:/Users/user/OneDrive/Desktop/MySQL/Onoineretail Analytics/SQL/05_views.sql";     
ERROR: 
Failed to open file '"C:\Users\user\OneDrive\Desktop\MySQL\Onoineretail Analytics\SQL\05_views.sql"', error: 22
mysql> mysql -u root -p
    -> source C:/mysql_scripts/01_create_db.sql;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'mysql -u root -p
source C:/mysql_scripts/01_create_db.sql' at line 1
mysql> source C:/mysql_scripts/01_create_db.sql;
Query OK, 1 row affected, 1 warning (0.04 sec)

Database changed
+-----------------+
| CurrentDatabase |
+-----------------+
| onlineretaildb  |
+-----------------+
1 row in set (0.00 sec)

mysql> source C:/mysql_scripts/02_create_tables.sql;
Database changed
Query OK, 0 rows affected (0.14 sec)

Query OK, 0 rows affected (0.03 sec)

Query OK, 0 rows affected (0.09 sec)

Query OK, 0 rows affected (0.07 sec)

mysql> source C:/mysql_scripts/03_insert_data.sql;
Database changed
Query OK, 10 rows affected (0.02 sec)
Records: 10  Duplicates: 0  Warnings: 0

Query OK, 10 rows affected (0.01 sec)
Records: 10  Duplicates: 0  Warnings: 0

Query OK, 10 rows affected (0.01 sec)
Records: 10  Duplicates: 0  Warnings: 0

Query OK, 13 rows affected (0.01 sec)
Records: 13  Duplicates: 0  Warnings: 0

mysql> source C:/mysql_scripts/04_analytics_query.sql;
Database changed
+-----------+------------+
| Country   | TotalSales |
+-----------+------------+
| USA       |    3300.00 |
| Canada    |    1205.00 |
| UK        |     920.00 |
| India     |     320.00 |
| Germany   |     250.00 |
| Australia |     180.00 |
| France    |      75.00 |
+-----------+------------+
7 rows in set (0.03 sec)

+-------------+---------------+
| ProductName | TotalQuantity |
+-------------+---------------+
| Laptop      |             3 |
| Desk Chair  |             3 |
| Pen         |             3 |
| Backpack    |             2 |
| Headphones  |             1 |
+-------------+---------------+
5 rows in set (0.00 sec)

ERROR 1305 (42000): FUNCTION onlineretaildb.DATA_FORMAT does not exist
+--------------+------------+
| CustomerName | TotalSpent |
+--------------+------------+
| Jack King    |    1500.00 |
| Alice Smith  |    1350.00 |
| Carol Lee    |    1205.00 |
| Bob Johnson  |     800.00 |
| David Brown  |     450.00 |
+--------------+------------+
5 rows in set (0.00 sec)

mysql> source C:/mysql_scripts/05_view.sql;
ERROR: 
Failed to open file 'C:\mysql_scripts\05_view.sql', error: 2
mysql> source C:/mysql_scripts/05_views.sql;
Database changed
Query OK, 0 rows affected (0.01 sec)

Query OK, 0 rows affected (0.01 sec)

mysql> SHOW TABLES;
+--------------------------+
| Tables_in_onlineretaildb |
+--------------------------+
| customers                |
| customersales            |
| orderdetails             |
| orders                   |
| products                 |
| productsales             |
+--------------------------+
6 rows in set (0.03 sec)

mysql> DESCRIBE Customers;
+--------------+--------------+------+-----+---------+----------------+
| Field        | Type         | Null | Key | Default | Extra          |
+--------------+--------------+------+-----+---------+----------------+
| CustomerID   | int          | NO   | PRI | NULL    | auto_increment |
| CustomerName | varchar(100) | YES  |     | NULL    |                |
| Email        | varchar(100) | YES  |     | NULL    |                |
| PhoneNumber  | varchar(15)  | YES  |     | NULL    |                |
| Country      | varchar(50)  | YES  |     | NULL    |                |
| City         | varchar(50)  | YES  |     | NULL    |                |
| PostalCode   | varchar(10)  | YES  |     | NULL    |                |
| JoinDate     | date         | YES  |     | NULL    |                |
+--------------+--------------+------+-----+---------+----------------+
8 rows in set (0.01 sec)

mysql> DESC Customers;
+--------------+--------------+------+-----+---------+----------------+
| Field        | Type         | Null | Key | Default | Extra          |
+--------------+--------------+------+-----+---------+----------------+
| CustomerID   | int          | NO   | PRI | NULL    | auto_increment |
| CustomerName | varchar(100) | YES  |     | NULL    |                |
| Email        | varchar(100) | YES  |     | NULL    |                |
| PhoneNumber  | varchar(15)  | YES  |     | NULL    |                |
| Country      | varchar(50)  | YES  |     | NULL    |                |
| City         | varchar(50)  | YES  |     | NULL    |                |
| PostalCode   | varchar(10)  | YES  |     | NULL    |                |
| JoinDate     | date         | YES  |     | NULL    |                |
+--------------+--------------+------+-----+---------+----------------+
8 rows in set (0.00 sec)

mysql> SHOW CREATE TABLE Customers\G
*************************** 1. row ***************************
       Table: Customers
Create Table: CREATE TABLE `customers` (
  `CustomerID` int NOT NULL AUTO_INCREMENT,
  `CustomerName` varchar(100) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `PhoneNumber` varchar(15) DEFAULT NULL,
  `Country` varchar(50) DEFAULT NULL,
  `City` varchar(50) DEFAULT NULL,
  `PostalCode` varchar(10) DEFAULT NULL,
  `JoinDate` date DEFAULT NULL,
  PRIMARY KEY (`CustomerID`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
1 row in set (0.00 sec)

mysql> SHOW TABLE Customers;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'Customers' at line 1
mysql> SHOW TABLES;
+--------------------------+
| Tables_in_onlineretaildb |
+--------------------------+
| customers                |
| customersales            |
| orderdetails             |
| orders                   |
| products                 |
| productsales             |
+--------------------------+
6 rows in set (0.00 sec)

mysql> SELECT 
    -> table_name AS 'Table_Name',
    -> column_name AS 'Column Name',
    -> column_type AS 'Data Type',
    -> is_nullable AS 'Nullable',
    -> column_key AS 'Key',
    -> extra AS 'Extra'
    -> FROM 
    -> information_schema.columns
    -> WHERE
    -> table_schema = DATABASE()
    -> ORDER BY 
    -> table_name, ordinal_position
    -> \G
*************************** 1. row ***************************
 Table_Name: customers
Column Name: CustomerID
  Data Type: int
   Nullable: NO
        Key: PRI
      Extra: auto_increment
*************************** 2. row ***************************
 Table_Name: customers
Column Name: CustomerName
  Data Type: varchar(100)
   Nullable: YES
        Key:
      Extra:
*************************** 3. row ***************************
 Table_Name: customers
Column Name: Email
  Data Type: varchar(100)
   Nullable: YES
        Key:
      Extra:
*************************** 4. row ***************************
 Table_Name: customers
Column Name: PhoneNumber
  Data Type: varchar(15)
   Nullable: YES
        Key:
      Extra:
*************************** 5. row ***************************
 Table_Name: customers
Column Name: Country
  Data Type: varchar(50)
   Nullable: YES
        Key:
      Extra:
*************************** 6. row ***************************
 Table_Name: customers
Column Name: City
  Data Type: varchar(50)
   Nullable: YES
        Key:
      Extra:
*************************** 7. row ***************************
 Table_Name: customers
Column Name: PostalCode
  Data Type: varchar(10)
   Nullable: YES
        Key:
      Extra:
*************************** 8. row ***************************
 Table_Name: customers
Column Name: JoinDate
  Data Type: date
   Nullable: YES
        Key:
      Extra:
*************************** 9. row ***************************
 Table_Name: customersales
Column Name: CustomerID
  Data Type: int
   Nullable: NO
        Key:
      Extra:
*************************** 10. row ***************************
 Table_Name: customersales
Column Name: CustomerName
  Data Type: varchar(100)
   Nullable: YES
        Key:
      Extra:
*************************** 11. row ***************************
 Table_Name: customersales
Column Name: TotalSpent
  Data Type: decimal(32,2)
   Nullable: YES
        Key:
      Extra:
*************************** 12. row ***************************
 Table_Name: orderdetails
Column Name: OrderDetailID
  Data Type: int
   Nullable: NO
        Key: PRI
      Extra: auto_increment
*************************** 13. row ***************************
 Table_Name: orderdetails
Column Name: OrderID
  Data Type: int
   Nullable: YES
        Key: MUL
      Extra:
*************************** 14. row ***************************
 Table_Name: orderdetails
Column Name: ProductID
  Data Type: int
   Nullable: YES
        Key: MUL
      Extra: 
*************************** 15. row ***************************
 Table_Name: orderdetails
Column Name: Quantity
  Data Type: int
   Nullable: YES
        Key:
      Extra:
*************************** 16. row ***************************
 Table_Name: orderdetails
Column Name: UnitPrice
  Data Type: decimal(10,2)
   Nullable: YES
        Key:
      Extra:
*************************** 17. row ***************************
 Table_Name: orderdetails
Column Name: Discount
  Data Type: decimal(5,2)
   Nullable: YES
        Key:
      Extra:
*************************** 18. row ***************************
 Table_Name: orders
Column Name: OrderID
  Data Type: int
   Nullable: NO
        Key: PRI
      Extra: auto_increment
*************************** 19. row ***************************
 Table_Name: orders
Column Name: CustomerID
  Data Type: int
   Nullable: YES
        Key: MUL
      Extra:
*************************** 20. row ***************************
 Table_Name: orders
Column Name: OrderDate
  Data Type: date
   Nullable: YES
        Key:
      Extra:
*************************** 21. row ***************************
 Table_Name: orders
Column Name: TotalAmount
  Data Type: decimal(10,2)
   Nullable: YES
        Key:
      Extra:
*************************** 22. row ***************************
 Table_Name: orders
Column Name: PaymentMethod
  Data Type: varchar(50)
   Nullable: YES
        Key:
      Extra:
*************************** 23. row ***************************
 Table_Name: orders
Column Name: Status
  Data Type: varchar(50)
   Nullable: YES
        Key:
      Extra:
*************************** 24. row ***************************
 Table_Name: products
Column Name: ProductID
  Data Type: int
   Nullable: NO
        Key: PRI
      Extra: auto_increment
*************************** 25. row ***************************
 Table_Name: products
Column Name: ProductName
  Data Type: varchar(100)
   Nullable: YES
        Key:
      Extra:
*************************** 26. row ***************************
 Table_Name: products
Column Name: Category
  Data Type: varchar(50)
   Nullable: YES
        Key:
      Extra:
*************************** 27. row ***************************
 Table_Name: products
Column Name: Price
  Data Type: decimal(10,2)
   Nullable: YES
        Key:
      Extra:
*************************** 28. row ***************************
 Table_Name: products
Column Name: StockQuantity
  Data Type: int
   Nullable: YES
        Key:
      Extra:
*************************** 29. row ***************************
 Table_Name: products
Column Name: Supplier
  Data Type: varchar(100)
   Nullable: YES
        Key:
      Extra:
*************************** 30. row ***************************
 Table_Name: productsales
Column Name: ProductID
  Data Type: int
   Nullable: NO
        Key: 
      Extra:
*************************** 31. row ***************************
 Table_Name: productsales
Column Name: ProductName
  Data Type: varchar(100)
   Nullable: YES
        Key:
      Extra:
*************************** 32. row ***************************
 Table_Name: productsales
Column Name: TotalQuantitySold
  Data Type: decimal(32,0)
   Nullable: YES
        Key:
      Extra:
*************************** 33. row ***************************
 Table_Name: productsales
Column Name: TotalRevenue
  Data Type: decimal(42,2)
   Nullable: YES
        Key:
      Extra:
33 rows in set (0.01 sec)

mysql> SHOW FULL TABLES WHERE Table_type = 'BASE TABLE';
+--------------------------+------------+
| Tables_in_onlineretaildb | Table_type |
+--------------------------+------------+
| customers                | BASE TABLE |
| orderdetails             | BASE TABLE |
| orders                   | BASE TABLE |
| products                 | BASE TABLE |
+--------------------------+------------+
4 rows in set (0.01 sec)

mysql> SELECT 
    -> table_name,
    -> coulumn_name
    -> column_type
    -> is_nullable;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'is_nullable' at line 5
mysql> SELECT 
    -> table_name,
    -> column_name,
    -> column_type,
    -> is_nullable,column_key, 
    -> extra
    -> FROM
    -> information_schema.columns
    -> WHERE
    -> table_schema = DATABASE()
    -> AND table_name IN (
    -> SELECT table_name
    -> FROM information_schema.tables
    -> WHERE table_type = 'BASE TABLE'
    -> AND table_schema =DATABASE()
    -> )
    -> ORDER BY 
    -> table_name, ordinal_position;
+--------------+---------------+---------------+-------------+------------+----------------+
| TABLE_NAME   | COLUMN_NAME   | COLUMN_TYPE   | IS_NULLABLE | COLUMN_KEY | EXTRA          |      
+--------------+---------------+---------------+-------------+------------+----------------+      
| customers    | CustomerID    | int           | NO          | PRI        | auto_increment |
| customers    | CustomerName  | varchar(100)  | YES         |            |                |
| customers    | Email         | varchar(100)  | YES         |            |                |
| customers    | PhoneNumber   | varchar(15)   | YES         |            |                |
| customers    | Country       | varchar(50)   | YES         |            |                |      
| customers    | City          | varchar(50)   | YES         |            |                |
| customers    | PostalCode    | varchar(10)   | YES         |            |                |
| customers    | JoinDate      | date          | YES         |            |                |
| orderdetails | OrderDetailID | int           | NO          | PRI        | auto_increment |      
| orderdetails | OrderID       | int           | YES         | MUL        |                |
| orderdetails | ProductID     | int           | YES         | MUL        |                |
| orderdetails | Quantity      | int           | YES         |            |                |      
| orderdetails | UnitPrice     | decimal(10,2) | YES         |            |                |
| orderdetails | Discount      | decimal(5,2)  | YES         |            |                |      
| orders       | OrderID       | int           | NO          | PRI        | auto_increment |
| orders       | CustomerID    | int           | YES         | MUL        |                |      
| orders       | OrderDate     | date          | YES         |            |                |
| orders       | TotalAmount   | decimal(10,2) | YES         |            |                |
| orders       | PaymentMethod | varchar(50)   | YES         |            |                |
| orders       | Status        | varchar(50)   | YES         |            |                |
| products     | ProductID     | int           | NO          | PRI        | auto_increment |
| products     | ProductName   | varchar(100)  | YES         |            |                |      
| products     | Category      | varchar(50)   | YES         |            |                |      
| products     | Price         | decimal(10,2) | YES         |            |                |
| products     | StockQuantity | int           | YES         |            |                |
| products     | Supplier      | varchar(100)  | YES         |            |                |      
+--------------+---------------+---------------+-------------+------------+----------------+      
26 rows in set (0.01 sec)

mysql> SHOW FULL TABLES WHERE Table_type = 'VIEW';
+--------------------------+------------+
| Tables_in_onlineretaildb | Table_type |
+--------------------------+------------+
| customersales            | VIEW       |
| productsales             | VIEW       |
+--------------------------+------------+
2 rows in set (0.00 sec)

mysql> SHOW CREATE VIEWS ProductSales;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'VIEWS ProductSales' at line 1
mysql> SHOW CREATE VIEW ProductSales;
+--------------+-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+----------------------+----------------------+
| View         | Create View



                               | character_set_client | collation_connection |
+--------------+-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+----------------------+----------------------+
| productsales | CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `productsales` AS select `p`.`ProductID` AS `ProductID`,`p`.`ProductName` AS `ProductName`,sum(`od`.`Quantity`) AS `TotalQuantitySold`,sum((`od`.`Quantity` * `od`.`UnitPrice`)) AS `TotalRevenue` from (`products` `p` join `orderdetails` `od` on((`p`.`ProductID` = `od`.`ProductID`))) group by `p`.`ProductID`,`p`.`ProductName` | cp850                | cp850_general_ci     |
+--------------+-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+----------------------+----------------------+
1 row in set (0.00 sec)

mysql> SHOW CREATE VIEW CustomerSales;
+---------------+--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+----------------------+----------------------+
| View          | Create View


                                                                   | character_set_client | collation_connection |
+---------------+--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+----------------------+----------------------+
| customersales | CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW 
`customersales` AS select `c`.`CustomerID` AS `CustomerID`,`c`.`CustomerName` AS `CustomerName`,sum(`o`.`TotalAmount`) AS `TotalSpent` from (`customers` `c` join `orders` `o` on((`c`.`CustomerID` 
= `o`.`CustomerID`))) group by `c`.`CustomerID`,`c`.`CustomerName` | cp850                | cp850_general_ci     |
+---------------+--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+----------------------+----------------------+
1 row in set (0.00 sec)

mysql> SELECT 
    -> table_name AS 'Table',
    -> GROUP_CONCAT(
    -> CONCAT(
    -> ' ', column_name,
    -> ' | ', column_type,
    -> ' | NULL: ', is_nullable,
    -> ' | KEY: ', column_key,
    -> ' |EXTRA: ', extra  
    -> )
    -> ORDER BY Ordinal_position
    -> SEPARATOR '\n'
    -> )AS 'Columns'
    -> FROM information_schema.columns
    -> WHERE table_schema = DATABASE()
    -> GROUP BY table_name
    -> ORDER BY table_name;
+---------------+-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| Table         | Columns



                                                        |
+---------------+-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| customers     |  CustomerID | int | NULL: NO | KEY: PRI |EXTRA: auto_increment
 CustomerName | varchar(100) | NULL: YES | KEY:  |EXTRA: 
 Email | varchar(100) | NULL: YES | KEY:  |EXTRA:
 PhoneNumber | varchar(15) | NULL: YES | KEY:  |EXTRA: 
 Country | varchar(50) | NULL: YES | KEY:  |EXTRA:
 City | varchar(50) | NULL: YES | KEY:  |EXTRA:
 PostalCode | varchar(10) | NULL: YES | KEY:  |EXTRA: 
 JoinDate | date | NULL: YES | KEY:  |EXTRA:  |
| customersales |  CustomerID | int | NULL: NO | KEY:  |EXTRA: 
 CustomerName | varchar(100) | NULL: YES | KEY:  |EXTRA:
 TotalSpent | decimal(32,2) | NULL: YES | KEY:  |EXTRA:


                                |
| orderdetails  |  OrderDetailID | int | NULL: NO | KEY: PRI |EXTRA: auto_increment
 OrderID | int | NULL: YES | KEY: MUL |EXTRA:
 ProductID | int | NULL: YES | KEY: MUL |EXTRA:
 Quantity | int | NULL: YES | KEY:  |EXTRA: 
 UnitPrice | decimal(10,2) | NULL: YES | KEY:  |EXTRA:
 Discount | decimal(5,2) | NULL: YES | KEY:  |EXTRA:
                                                                     |
| orders        |  OrderID | int | NULL: NO | KEY: PRI |EXTRA: auto_increment
 CustomerID | int | NULL: YES | KEY: MUL |EXTRA:
 OrderDate | date | NULL: YES | KEY:  |EXTRA:
 TotalAmount | decimal(10,2) | NULL: YES | KEY:  |EXTRA: 
 PaymentMethod | varchar(50) | NULL: YES | KEY:  |EXTRA:
 Status | varchar(50) | NULL: YES | KEY:  |EXTRA:
                                                           |
| products      |  ProductID | int | NULL: NO | KEY: PRI |EXTRA: auto_increment
 ProductName | varchar(100) | NULL: YES | KEY:  |EXTRA: 
 Category | varchar(50) | NULL: YES | KEY:  |EXTRA:
 Price | decimal(10,2) | NULL: YES | KEY:  |EXTRA: 
 StockQuantity | int | NULL: YES | KEY:  |EXTRA:
 Supplier | varchar(100) | NULL: YES | KEY:  |EXTRA:
                                                          |
| productsales  |  ProductID | int | NULL: NO | KEY:  |EXTRA: 
 ProductName | varchar(100) | NULL: YES | KEY:  |EXTRA:
 TotalQuantitySold | decimal(32,0) | NULL: YES | KEY:  |EXTRA: 
 TotalRevenue | decimal(42,2) | NULL: YES | KEY:  |EXTRA:

                                                                    |
+---------------+-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
6 rows in set (0.01 sec)