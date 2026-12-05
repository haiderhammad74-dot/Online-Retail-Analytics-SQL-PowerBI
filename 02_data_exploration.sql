-- 02. Explore raw data AND identify data quality issues
USE project2;

SELECT * FROM project2.project_2_raw LIMIT 10;
SELECT DISTINCT country FROM project2.project_2_raw;

SELECT COUNT(DISTINCT country) FROM project2.project_2_raw;

SELECT COUNT(*) AS total_record FROM project2.project_2_raw WHERE country ='united kingdom';

SELECT country, COUNT(*) AS total_record FROM project2.project_2_raw GROUP BY country ORDER BY total_record DESC;

SELECT country ,COUNT(*) AS total_record FROM project2.project_2_raw GROUP BY country ORDER BY total_record DESC LIMIT 5 ;

SELECT COUNT(DISTINCT customerID) AS total_customers FROM project2.project_2_raw;

SELECT COUNT(*)
FROM project2.project_2_raw
WHERE customerID IS NULL OR customerID = '';

SELECT ROUND(COUNT(*) *100 / NULLIF((SELECT COUNT(*) FROM project2.project_2_raw), 0),2)
AS missing_data_percentage
FROM project2.project_2_raw
WHERE customerID IS NULL OR customerID ='';

SELECT SUM(duplicate_count -1 ) AS total_duplicate FROM (SELECT InvoiceNo, StockCode, Description, Quantity, InvoiceDate, UnitPrice, CustomerID, Country, COUNT(*) AS duplicate_count FROM project2.project_2_raw GROUP BY InvoiceNo,
 StockCode,
 Description,
 Quantity,
 InvoiceDate,
 UnitPrice,
 CustomerID,
 Country HAVING COUNT(*)>1) AS duplicates;

 SELECT COUNT(*) AS negative_quantity_records FROM project2.project_2_raw WHERE Quantity < 0;

 SELECT COUNT(*) AS cancelled_invoice_records FROM project2.project_2_raw WHERE InvoiceNo LIKE 'c%';

 SELECT COUNT(*) AS invalid_unitprice_records FROM project2.project_2_raw WHERE UnitPrice <= 0;

 SELECT COUNT(*) AS missing_description_records FROM project2.project_2_raw WHERE Description IS NULL OR Description ='';

 SELECT SUM(
             CASE
				WHEN Country IS NULL OR Country = '' THEN 1
                ELSE 0
                END) AS missing_country , SUM(CASE
				WHEN StockCode IS NULL OR StockCode = '' THEN 1
                ELSE 0
                END) AS missing_StockCode , SUM(CASE
				WHEN InvoiceNo IS NULL OR InvoiceNo = '' THEN 1
                ELSE 0
                END) AS missing_InvoiceNo FROM project2.project_2_raw;

 SELECT SUM(
		CASE
             WHEN Quantity IS NULL THEN 1
             ELSE 0
              END) AS missing_quantity , SUM(
		CASE
             WHEN UnitPrice IS NULL THEN 1
             ELSE 0
              END) AS missing_UnitPrice FROM project2.project_2_raw;

 SELECT COUNT(*) FROM project2.project_2_raw WHERE InvoiceDate IS NULL OR InvoiceDate = '';

 SELECT(InvoiceDate) FROM project2.project_2_raw LIMIT 10;
