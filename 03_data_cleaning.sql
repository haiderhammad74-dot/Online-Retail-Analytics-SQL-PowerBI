-- 03. Data cleaning and valid sales view
USE project2;

CREATE TABLE project_2_staging AS SELECT * FROM project_2_raw;
SELECT COUNT(*) FROM project_2_staging;

-- Convert invoice dates from text to datetime.
SELECT InvoiceDate, STR_TO_DATE(InvoiceDate, '%m/%d/%Y %H:%i')
FROM project_2_staging LIMIT 10;
ALTER TABLE project_2_staging ADD COLUMN InvoiceDate_Converted DATETIME;
SET @previous_safe_updates = @@SQL_SAFE_UPDATES;
SET SQL_SAFE_UPDATES = 0;
UPDATE project_2_staging
SET InvoiceDate_Converted = STR_TO_DATE(InvoiceDate, '%m/%d/%Y %H:%i');
SELECT COUNT(*) AS invalid_dates FROM project_2_staging
WHERE InvoiceDate_Converted IS NULL;
SELECT MIN(InvoiceDate_Converted), MAX(InvoiceDate_Converted)
FROM project_2_staging;

-- Remove exact duplicate records using ROW_NUMBER.
CREATE TABLE project_2_cleaned AS
WITH ranked_rows AS (
    SELECT *, ROW_NUMBER() OVER (
        PARTITION BY InvoiceNo, StockCode, Description, Quantity,
                     InvoiceDate, UnitPrice, CustomerID, Country
        ORDER BY InvoiceNo
    ) AS row_no
    FROM project_2_staging
)
SELECT * FROM ranked_rows WHERE row_no = 1;
ALTER TABLE project_2_cleaned DROP COLUMN row_no;

-- Normalize blank values without removing anonymous sales.
UPDATE project_2_cleaned SET CustomerID = NULL WHERE TRIM(CustomerID) = '';
UPDATE project_2_cleaned SET Description = NULL WHERE TRIM(Description) = '';
SET SQL_SAFE_UPDATES = @previous_safe_updates;

-- Keep cancelled and invalid transactions in the cleaned table for auditing.
CREATE OR REPLACE VIEW valid_sales AS
SELECT * FROM project_2_cleaned
WHERE Quantity > 0 AND UnitPrice > 0 AND InvoiceNo NOT LIKE 'c%';

SELECT COUNT(*) AS cleaned_records FROM project_2_cleaned;
SELECT COUNT(*) AS valid_sales_records FROM valid_sales;
