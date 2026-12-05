select * from project2.project_2_raw limit 10;
select distinct country from project2.project_2_raw;

select count(distinct country) from project2.project_2_raw;

select count(*) as total_record from project2.project_2_raw where country ='united kingdom';

select country, count(*) as total_record from project2.project_2_raw group by country order by total_record desc;

select country ,count(*) as total_record from project2.project_2_raw group by country order by total_record desc limit 5 ;

select count(distinct customerID) as total_customers from project2.project_2_raw;

select count(*)
from project2.project_2_raw
where customerID is null or customerID = '';


select round(count(*) *100 / 541909,2)
as missing_data_percentage
from project2.project_2_raw
where customerID is null or customerID ='';


select sum(duplicate_count -1 ) as total_duplicate from (select *,count(*) AS duplicate_count from project2.project_2_raw group by InvoiceNo,
 StockCode,
 Description,
 Quantity,
 InvoiceDate,
 UnitPrice,
 CustomerID,
 Country having count(*)>1) as dublicates;
 
 
 select count(*) as negative_quantaty_record from project2.project_2_raw where Quantity < 0;
 
 
 select count(*) as cancelled_invoice_records from project2.project_2_raw where InvoiceNo like 'c%';
 
 select count(*) as negative_unitprice_records from project2.project_2_raw where UnitPrice <= 0;
 
 
 select count(*) as missing_description_records from project2.project_2_raw where Description is null or Description ='';
 
 
 
 
 select sum(
             case
				when Country is null or Country = '' then 1
                else 0 
                end) as missing_country , sum(case
				when StockCode is null or StockCode = '' then 1
                else 0 
                end) as missing_StockCode , sum(case
				when InvoiceNo is null or InvoiceNo = '' then 1
                else 0 
                end) as missing_InvoiceNo from project2.project_2_raw;
                
                
 select sum(
		case
             when Quantity is null then 1
             else 0 
              end) as missing_quantity , sum(
		case
             when UnitPrice is null then 1
             else 0 
              end) as missing_UnitPrice from project2.project_2_raw;
              
              
			
 select count(*) from project2.project_2_raw where InvoiceDate is null or InvoiceDate = '';
 
 
 
 select(InvoiceDate) from project2.project_2_raw limit 10;