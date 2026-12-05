use project2;
create table project_2_staging as select * from project_2_raw;
select count(*) from project_2_staging;
select InvoiceDate , STR_TO_DATE(InvoiceDate, '%m/%d/%Y %H:%i' )from project_2_staging limit 10;
select count(*) from project_2_staging where STR_TO_DATE(InvoiceDate, '%m/%d/%Y %H:%i' ) is null;
alter table project_2_staging add column InvoiceDate_Converted datetime;
select  InvoiceDate_Converted  from project_2_staging;

SET SQL_SAFE_UPDATES = 0;
update project_2_staging set InvoiceDate_Converted = STR_TO_DATE(InvoiceDate, '%m/%d/%Y %H:%i' );
select count(*) from  project_2_staging where InvoiceDate_Converted is null;

set sql_safe_updates = 1;
select min(InvoiceDate_Converted ), max(InvoiceDate_Converted ) from project_2_staging;
select * , row_number() over(partition by 
InvoiceNo,
StockCode,
Description,
Quantity,
InvoiceDate,
UnitPrice,
CustomerID,
Country ORDER BY InvoiceNo )as row_no from project_2_staging ;