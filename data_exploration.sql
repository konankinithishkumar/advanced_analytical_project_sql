/* Date Exploaration */
/* identify the earliest and latest dates (boundaries) 
understand the scope of data and the timespan..
*/
select max(order_date) as last_orderdate,min(order_date) as firstorderdate,
timestampdiff(month,min(order_date),max(order_date))
 from fact_sales;
 
 /*finding the youngest and the oldest customer..*/
 select timestampdiff(year,min(birthdate),now()) as oldest_customer ,timestampdiff(year,max(birthdate),now()) as youngest_customer from dim_customers;