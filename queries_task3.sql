
-- Task 3: SQL Basics – Filtering + Sorting + Aggregations
-- Schema
CREATE TABLE IF NOT EXISTS orders (
    OrderID TEXT PRIMARY KEY,
    OrderDate DATE,
    CustomerName TEXT,
    Category TEXT,
    SubCategory TEXT,
    Region TEXT,
    Sales REAL,
    Profit REAL
);

-- 1) Record count verification
SELECT COUNT(*) AS row_count FROM orders;

-- 2) Basic select preview
SELECT OrderID, OrderDate, CustomerName, Category, Region, Sales, Profit
FROM orders
ORDER BY OrderDate
LIMIT 10;

-- 3) Filtering with WHERE (example: category = 'Technology')
SELECT OrderID, CustomerName, Sales
FROM orders
WHERE Category = 'Technology'
ORDER BY Sales DESC;

-- 4) Sorting top sales items (ORDER BY)
SELECT OrderID, Category, SubCategory, Sales
FROM orders
ORDER BY Sales DESC
LIMIT 5;

-- 5) Aggregations grouped by Category and Region
SELECT Category, Region,
       SUM(Sales)   AS total_sales,
       AVG(Profit)  AS avg_profit,
       COUNT(*)     AS orders_count
FROM orders
GROUP BY Category, Region
ORDER BY total_sales DESC;

-- 6) HAVING to filter grouped results (only show categories with Sales > 1000)
SELECT Category,
       SUM(Sales) AS total_sales
FROM orders
GROUP BY Category
HAVING SUM(Sales) > 1000
ORDER BY total_sales DESC;

-- 7) BETWEEN for date ranges (monthly example: 2019-03)
SELECT OrderID, OrderDate, CustomerName, Sales
FROM orders
WHERE OrderDate BETWEEN '2019-03-01' AND '2019-03-31'
ORDER BY Sales DESC;

-- 8) LIKE for pattern search (customer names starting with 'A')
SELECT DISTINCT CustomerName
FROM orders
WHERE CustomerName LIKE 'A%'
ORDER BY CustomerName;

-- 9) Top 5 customers by total spend
SELECT CustomerName, SUM(Sales) AS total_spend
FROM orders
GROUP BY CustomerName
ORDER BY total_spend DESC
LIMIT 5;
