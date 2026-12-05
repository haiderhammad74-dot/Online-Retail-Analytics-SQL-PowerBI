select sum(Quantity*UnitPrice) as revenue from valid_sales ;
select count(distinct InvoiceNo) as unique_orders from valid_sales;
select sum(Quantity) as total_units from valid_sales;
select round(sum(Quantity*UnitPrice)/count(distinct InvoiceNo), 2)as AOV from valid_sales;
select count(distinct CustomerID) as total_customers from valid_sales;
select DATE_FORMAT(InvoiceDate_Converted, '%Y-%m') AS months,
       SUM(Quantity * UnitPrice) AS revenue  from valid_sales group by months order by months asc;
       
       
       
select StockCode,sum(Quantity * UnitPrice) as top_product from valid_sales where StockCode NOT IN ('DOT', 'POST', 'M') group by StockCode order by top_product desc limit 10;
select DISTINCT StockCode, Description from valid_sales where StockCode in ('DOT', 'POST', 'M')  ;
select country,sum(Quantity * UnitPrice) as top_country from valid_sales group by country order by top_country desc limit 10;
select CustomerID, sum(Quantity * UnitPrice) as top_customers from valid_sales where CustomerID is not null group by CustomerID order by top_customers desc limit 10;
select CustomerID, COUNT(DISTINCT InvoiceNo) AS total_orders FROM valid_sales WHERE CustomerID IS NOT NULL GROUP BY CustomerID  having total_orders >1;



select CustomerID, sum(Quantity * UnitPrice) as total_spending , CASE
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

select count(distinct InvoiceNo) as cancelled_order from project_2_cleaned where InvoiceNo like 'c%';


select  ABS(SUM(Quantity * UnitPrice)) AS cancellation_value from project_2_cleaned WHERE InvoiceNo LIKE 'c%';


