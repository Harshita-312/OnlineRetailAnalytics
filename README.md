--------------------------------------
Online Retail Data Analysis Project
--------------------------------------

-----------------
Project Overview
-----------------
- This project focuses on analyzing an Online Retail dataset using SQL.
- The goal was to practice data cleaning, table creation, and advanced query writing while deriving meaningful insights from the dataset.
- All queries and steps were written and executed by me.


--------------
Datasets Used
--------------
- Merged dataset: online_retail_merged.csv — used for testing and generating results.

- Full dataset: Queries for the full dataset are provided in real_dataset.sql, but the dataset could not be fully loaded due to system size and access limitations.


--------------
Project Steps
--------------
1. Database and Table Creation
- Created the database OnlineRetail_Real
- Defined tables with proper column types and constraints

2. Data Loading
- Loaded the merged CSV dataset into MySQL Workbench
- Verified data integrity with sample queries

3. Data Cleaning
- Removed rows with missing Customer ID
- Removed rows with non-positive Quantity or UnitPrice

4. Analysis Queries
- Aggregated total sales by country
- Identified top-selling products by quantity
- Generated other insights through SQL queries

5. Views Queries
- Views created to simplify analysis are included in `views.sql`.


--------
Results
--------
- All results shown in the results/ folder are based on the merged dataset.

----------------------
Notes
----------------------
- All SQL queries in the sql/ folder were authored by me.
- Due to system restrictions, the full dataset could not be loaded, but the queries are written to handle it.
- This project demonstrates proper SQL skills, data cleaning, and analytical capabilities even with the merged dataset.

-----
