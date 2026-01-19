
# Task 3: SQL Basics – Filtering, Sorting, Aggregations

**Dataset:** Synthetic mini Superstore-style sample created for demonstration (no external download needed).

## How to Reproduce
1. Create a database (MySQL/PostgreSQL/SQLite).
2. Create table `orders` with columns: OrderID (TEXT), OrderDate (DATE), CustomerName (TEXT), Category (TEXT), SubCategory (TEXT), Region (TEXT), Sales (REAL), Profit (REAL).
3. Load data from your CSV (or use the INSERTs provided in your environment).
4. Run queries from `queries_task3.sql`.
5. Export results of the summary query to `sales_summary.csv`.

## What Each Query Does
- **Record count verification**: Confirms row count matches CSV.
- **Basic SELECT preview**: Shows first 10 rows ordered by date.
- **WHERE filter**: Filters Technology category.
- **ORDER BY top sales**: Finds highest sales orders.
- **Aggregations (GROUP BY Category, Region)**: Computes SUM(Sales), AVG(Profit), COUNT(*).
- **HAVING**: Returns only categories whose total sales exceed a threshold.
- **BETWEEN (date range)**: Example monthly report for March 2019.
- **LIKE (pattern)**: Customers whose names start with 'A'.
- **Top 5 customers by total spend**: Ranks customers via SUM(Sales).

## Interview Q&A
**Q: Difference between WHERE and HAVING?**  
A: `WHERE` filters **rows before grouping**; `HAVING` filters **groups after GROUP BY**.

**Q: How does GROUP BY work?**  
A: It partitions rows into groups with the same grouping column(s), then aggregate functions (SUM/AVG/COUNT) compute one result per group.

**Q: When do you use ORDER BY?**  
A: To sort the result set by one or more columns/expressions (ASC/DESC), typically after selection/aggregation.

**Q: What about NULLs in SUM/AVG?**  
A: In SQL, `SUM` and `AVG` **ignore NULLs**. `COUNT(*)` counts rows, `COUNT(col)` ignores NULLs in that column.

**Q: Query to find top 5 customers by total spend?**  
```sql
SELECT CustomerName, SUM(Sales) AS total_spend
FROM orders
GROUP BY CustomerName
ORDER BY total_spend DESC
LIMIT 5;
```

## Notes
- This deliverable uses a **synthetic dataset** purely for demonstration due to environment constraints.
- The SQL is ANSI-friendly and works in MySQL/PostgreSQL/SQLite with minor/no changes.

