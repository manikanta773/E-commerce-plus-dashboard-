create database Ecommercepulse;
use Ecommercepulse;
select count(*) from onlineretail;
select top 10 * from onlineretail;
drop table onlineretail_cleaned;
select top 1 InvoiceDate,UnitPrice from onlineretail;
select * into onlineretail_cleaned from onlineretail;
select count(*) as totalrows from onlineretail_cleaned;
select count(*) as missingcustomerids from onlineretail_cleaned where customerid is null;
select count(*) as cancelorders from onlineretail_cleaned where invoiceno like 'c%';
select count(*) as negativequantity from onlineretail_cleaned where quantity<0;
select count(*) as invalidunitprice from onlineretail_cleaned where unitprice<=0;
select * into onlineretail_cleaned from onlineretail; -- create table
delete from onlineretail_cleaned where invoiceno like 'c%'; --Data cleaning
delete from onlineretail_cleaned where quantity<=0;
delete from onlineretail_cleaned where unitprice<=0;
delete from onlineretail_cleaned where customerid is null;
select count(*) as cleanedrows from onlineretail_cleaned;  
select sum(quantity*unitprice) as totalrevenue from onlineretail_cleaned;  --Total Revenue
select count(distinct invoiceno) as totalorders from onlineretail_cleaned;  
select count(distinct customerid) as totalcustomers from onlineretail_cleaned;
select stockcode,sum(quantity*unitprice) as revenue from onlineretail_cleaned group by stockcode order by revenue desc;
select country,sum(quantity*unitprice) as revenue from onlineretail_cleaned group by country order by revenue desc;
select customerid,sum(quantity*unitprice) as totalspent from onlineretail_cleaned group by customerid order by totalspent desc;
select format(invoicedate,'yyy-mm') as month,sum(quantity*unitprice) as revenue from onlineretail_cleaned group by format(invoicedate,'yyy-mm') order by month;
select customerid,count(distinct invoiceno) as orders from onlineretail_cleaned group by customerid having count(distinct invoiceno)>1;
select stockcode,sum(quantity) as totalqty from onlineretail_cleaned group by stockcode order by totalqty desc;
Select country,sum(quantity*unitprice) as revenue,count(distinct invoiceno) as totalorders,count(distinct customerid) as totalcustomers from onlineretail_cleaned group by country;
select format(invoicedate,'yyy-mm') as month,sum(quantity*unitprice) as revenue from onlineretail_cleaned group by format(invoicedate,'yyy-mm'); 
select stockcode,sum(quantity) as totalquantity,sum(quantity*unitprice) as revenue from onlineretail_cleaned group by stockcode;
select top 10 country,sum(quantity*unitprice) as revenue from onlineretail_cleaned group by country order by revenue desc; (#top 10 countries)
select avg(quantity*unitprice) as averageordervalue from onlineretail_cleaned;(#avg order value)
select top 10 description,count(*) as totalorders from onlineretail_cleaned group by description order by totalorders desc; #(frequntly porducts)
select top 10 description,sum(quantity) as totalquantity from onlineretail_cleaned group by description order by totalquantity desc; #(high quantity sold)
select top 10 description,sum(quantity*unitprice) as revenue from onlineretail_cleaned group by description order by revenue desc; #(best sell product revenue)
select datename(month,invoicedate) as monthname,sum(quantity*unitprice) as revenue from onlineretail_cleaned group by datename(month,invoicedate),month(invoicedate) order by month(invoicedate); #(sales by month)
create view vw_revenue as select *,quantity*unitprice as revenue from onlineretail_cleaned;
create view vw_countryrevenue as select country,sum(quantity*unitprice) as revenue from onlineretail_cleaned group by country;
create procedure gettopcustomers as begin select top 10 customerid,sum(quantity*unitprice) as revenue from onlineretail_cleaned group by customerid order by revenue desc; end;
drop procedure gettopcustomers;
exec gettopcustomers;
select * from vw_revenue;