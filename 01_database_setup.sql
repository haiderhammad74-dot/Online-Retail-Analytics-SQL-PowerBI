-- 01. Database setup and CSV import (MySQL 8.0)
CREATE DATABASE IF NOT EXISTS project2;
USE project2;

CREATE TABLE project_2_raw (
    InvoiceNo TEXT,
    StockCode TEXT,
    Description TEXT,
    Quantity INT,
    InvoiceDate TEXT,
    UnitPrice DECIMAL(12,4),
    CustomerID TEXT,
    Country TEXT
);

-- Replace the path with your local CSV path before running.
-- LOCAL INFILE must be enabled on the client and server.
SHOW VARIABLES LIKE 'local_infile';
-- If needed, ask your administrator to enable local_infile.
-- Import once into the empty table to avoid duplicate imports.
LOAD DATA LOCAL INFILE 'path/to/project_2_raw.csv'
INTO TABLE project_2_raw
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(InvoiceNo, StockCode, Description, Quantity,
 InvoiceDate, UnitPrice, CustomerID, Country);

DESCRIBE project_2_raw;
SELECT COUNT(*) AS total_records FROM project_2_raw;
