-- 04. Business analysis AND customer segmentation
USE project2;

SELECT SUM(Quantity*UnitPrice) AS revenue FROM valid_sales ;
SELECT COUNT(DISTINCT InvoiceNo) AS unique_orders FROM valid_sales;
SELECT SUM(Quantity) AS total_units FROM valid_sales;
SELECT ROUND(SUM(Quantity*UnitPrice)/COUNT(DISTINCT InvoiceNo), 2)AS AOV FROM valid_sales;
SELECT COUNT(DISTINCT CustomerID) AS total_customers FROM valid_sales;
SELECT DATE_FORMAT(InvoiceDate_Converted, '%Y-%m') AS months,
       SUM(Quantity * UnitPrice) AS revenue  FROM valid_sales GROUP BY months ORDER BY months ASC;

SELECT StockCode,SUM(Quantity * UnitPrice) AS top_product FROM valid_sales WHERE StockCode NOT IN ('DOT', 'POST', 'M') GROUP BY StockCode ORDER BY top_product DESC LIMIT 10;
SELECT DISTINCT StockCode, Description FROM valid_sales WHERE StockCode IN ('DOT', 'POST', 'M')  ;
SELECT country,SUM(Quantity * UnitPrice) AS top_country FROM valid_sales GROUP BY country ORDER BY top_country DESC LIMIT 10;
SELECT CustomerID, SUM(Quantity * UnitPrice) AS top_customers FROM valid_sales WHERE CustomerID IS NOT NULL GROUP BY CustomerID ORDER BY top_customers DESC LIMIT 10;
SELECT CustomerID, COUNT(DISTINCT InvoiceNo) AS total_orders FROM valid_sales WHERE CustomerID IS NOT NULL GROUP BY CustomerID  HAVING total_orders >1;

SELECT CustomerID, SUM(Quantity * UnitPrice) AS total_spending , CASE
    WHEN SUM(Quantity * UnitPrice) >= 5000 THEN 'High Value'
    WHEN SUM(Quantity * UnitPrice) >= 1000 THEN 'Medium Value'
    ELSE 'Low Value'
END AS customer_segment FROM valid_sales WHERE CustomerID IS NOT NULL GROUP BY CustomerID;

WITH customer_cte AS (
    SELECT CustomerID,
           SUM(Quantity * UnitPrice) AS total_spending,
           CASE
               WHEN SUM(Quantity * UnitPrice) >= 5000 THEN 'High Value'
               WHEN SUM(Quantity * UnitPrice) >= 1000 THEN 'Medium Value'
               ELSE 'Low Value'
           END AS customer_segment
    FROM valid_sales
    WHERE CustomerID IS NOT NULL
    GROUP BY CustomerID
)SELECT customer_segment,
       COUNT(*) AS total_customers
FROM customer_cte
GROUP BY customer_segment ;

SELECT COUNT(DISTINCT InvoiceNo) AS cancelled_order FROM project_2_cleaned WHERE InvoiceNo LIKE 'c%';

SELECT  ABS(SUM(Quantity * UnitPrice)) AS cancellation_value FROM project_2_cleaned WHERE InvoiceNo LIKE 'c%';

-- Repeat customer COUNT AND rate
WITH repeat_customers AS (
    SELECT CustomerID FROM valid_sales
    WHERE CustomerID IS NOT NULL
    GROUP BY CustomerID HAVING COUNT(DISTINCT InvoiceNo) > 1
)
SELECT COUNT(*) AS repeat_customers,
       ROUND(100.0 * COUNT(*) / NULLIF((SELECT COUNT(DISTINCT CustomerID) FROM valid_sales), 0), 2) AS repeat_customer_rate
FROM repeat_customers;

-- Cancellation rate: cancelled orders / (valid orders + cancelled orders)
WITH order_counts AS (
    SELECT (SELECT COUNT(DISTINCT InvoiceNo) FROM valid_sales) AS valid_orders,
           (SELECT COUNT(DISTINCT InvoiceNo) FROM project_2_cleaned WHERE InvoiceNo LIKE 'c%') AS cancelled_orders
)
SELECT ROUND(100.0 * cancelled_orders / NULLIF(valid_orders + cancelled_orders, 0), 2) AS cancellation_rate
FROM order_counts;
