create database project2;
use project2;

create table project2.project_2_raw (
 InvoiceNo text,
 StockCode text,
 Description text,
 Quantity int,
 InvoiceDate text,
 UnitPrice decimal(12,4),
 CustomerID text,
 Country text
);

describe project2.project_2_raw;
SELECT COUNT(*) AS total_records
FROM project2.project_2_raw;

SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;
TRUNCATE TABLE project2.project_2_raw;


LOAD DATA LOCAL INFILE
'C:/Users/wali_/OneDrive/Desktop/project_2_raw.csv'
INTO TABLE project2.project_2_raw
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(InvoiceNo, StockCode, Description, Quantity,
 InvoiceDate, UnitPrice, CustomerID, Country);
 
 SET GLOBAL local_infile = 0;
